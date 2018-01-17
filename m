From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] substitute-paths: init
Date: Wed, 17 Jan 2018 00:36:54 +0000
Message-ID: <33961.patch.ff44511e9a68@nixpkgs.nixlore.dev>
In-Reply-To: <33961@nixpkgs.nixlore.dev>
References: <33961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33961/commits/ff44511e9a68d14f4931382dd185eda5ef44d546
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../substitute-paths/default.nix              |  24 +++
 pkgs/build-support/substitute-paths/main.go   | 164 ++++++++++++++++++
 .../substitute-paths/main_test.go             |  35 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 225 insertions(+)
 create mode 100644 pkgs/build-support/substitute-paths/default.nix
 create mode 100644 pkgs/build-support/substitute-paths/main.go
 create mode 100644 pkgs/build-support/substitute-paths/main_test.go

diff --git a/pkgs/build-support/substitute-paths/default.nix b/pkgs/build-support/substitute-paths/default.nix
new file mode 100644
index 000000000000..4ed13d9b5ace
--- /dev/null
+++ b/pkgs/build-support/substitute-paths/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, go, removeReferencesTo }:
+
+stdenv.mkDerivation {
+  name = "substitute-paths";
+
+  src = ./.;
+
+  nativeBuildInputs = [ go removeReferencesTo ];
+
+  buildPhase = ''
+    go build -o $name
+    remove-references-to -t ${go} $name
+  '';
+
+  checkPhase = ''
+    go test
+  '';
+
+  installPhase = ''
+    install -Dt $out/bin $name
+  '';
+
+  doCheck = true;
+}
diff --git a/pkgs/build-support/substitute-paths/main.go b/pkgs/build-support/substitute-paths/main.go
new file mode 100644
index 000000000000..17dbf09b15d3
--- /dev/null
+++ b/pkgs/build-support/substitute-paths/main.go
@@ -0,0 +1,164 @@
+package main
+
+import (
+	"bytes"
+	"flag"
+	"fmt"
+	"io/ioutil"
+	"log"
+	"os"
+	"path/filepath"
+	"regexp"
+	"runtime"
+	"sort"
+	"strings"
+)
+
+const BinPattern = "(/usr)?/bin/(env )?{}"
+
+var (
+	flList    = flag.Bool("l", false, "list files in PATH")
+	flPath    = flag.String("p", os.Getenv("PATH"), "PATH")
+	flPattern = flag.String("r", BinPattern, "regex to be replaced, with {} for basename placeholder")
+)
+
+func main() {
+	log.SetFlags(log.Lshortfile)
+	flag.Parse()
+	if _, err := regexp.Compile(*flPattern); err != nil {
+		log.Fatal(err)
+	}
+
+	files := flag.Args()
+	dirs := filepath.SplitList(*flPath)
+	table := makeLookupTable(dirs)
+	replacer := makeReplacer(*flPattern, table)
+
+	if *flList {
+		listTable(table)
+	}
+
+	for err := range pRunStrings(files, func(file string) error {
+		return replaceInFile(file, replacer)
+	}) {
+		if err != nil {
+			log.Fatal(err)
+		}
+	}
+}
+
+// pRunStrings runs f on each x in xs in parallel and yields errors in any order.
+func pRunStrings(xs []string, f func(string) error) chan error {
+	errors := make(chan error)
+	queue := make(chan struct{}, runtime.NumCPU())
+	results := make(chan error)
+	for _, x := range xs {
+		go func(x string) {
+			queue <- struct{}{}
+			results <- f(x)
+			<-queue
+		}(x)
+	}
+	go func() {
+		for range xs {
+			errors <- <-results
+		}
+		close(errors)
+	}()
+	return errors
+}
+
+// makeLookupTable returns a map from basenames to absolute paths of files in
+// dirs, preferring earlier dirs on conflicts.
+func makeLookupTable(dirs []string) map[string]string {
+	table := map[string]string{}
+	for _, reldir := range dirs {
+		dir, err := filepath.Abs(reldir)
+		if err != nil {
+			continue
+		}
+		files, err := ioutil.ReadDir(dir)
+		if err != nil {
+			continue
+		}
+		for _, file := range files {
+			name := file.Name()
+			if table[name] == "" {
+				table[name] = filepath.Join(dir, name)
+			}
+		}
+	}
+	return table
+}
+
+// listTable prints basenames and absolute paths in the table, sorted by basename.
+func listTable(table map[string]string) {
+	var list []string
+	for name := range table {
+		list = append(list, name)
+	}
+	sort.Strings(list)
+	for _, name := range list {
+		fmt.Println(name, table[name])
+	}
+}
+
+// makeReplacer returns a []byte mapper that applies table translations to the
+// matches of the pattern with {} replaced by a basename.
+func makeReplacer(pattern string, table map[string]string) func([]byte) []byte {
+	var names []string
+	for name := range table {
+		names = append(names, regexp.QuoteMeta(name))
+	}
+	alts := "(?P<basename>" + strings.Join(names, "|") + ")"
+	pattern = strings.Replace(pattern, "{}", alts, -1)
+	rx := regexp.MustCompile(pattern)
+	rx.Longest()
+
+	var basenameSubexps []int
+	for i, s := range rx.SubexpNames() {
+		if s == "basename" {
+			basenameSubexps = append(basenameSubexps, i)
+		}
+	}
+
+	replaceMatch := func(match []byte) []byte {
+		submatches := rx.FindSubmatch(match)
+		for _, i := range basenameSubexps {
+			replacement := table[string(submatches[i])]
+			if replacement != "" {
+				return []byte(replacement)
+			}
+		}
+		return match
+	}
+
+	return func(src []byte) []byte {
+		return rx.ReplaceAllFunc(src, replaceMatch)
+	}
+}
+
+// replaceInFile applies a []byte mapper to the contents of the file at path.
+func replaceInFile(path string, replace func([]byte) []byte) (err error) {
+	data, err := ioutil.ReadFile(path)
+	if err != nil {
+		return
+	}
+	replacement := replace(data)
+	if bytes.Equal(replacement, data) {
+		return
+	}
+
+	f, err := os.OpenFile(path, os.O_WRONLY|os.O_TRUNC, 0)
+	if err != nil {
+		return
+	}
+	defer func() {
+		cerr := f.Close()
+		if err == nil {
+			err = cerr
+		}
+	}()
+	_, err = f.Write(replacement)
+	return
+}
diff --git a/pkgs/build-support/substitute-paths/main_test.go b/pkgs/build-support/substitute-paths/main_test.go
new file mode 100644
index 000000000000..21876e0fae60
--- /dev/null
+++ b/pkgs/build-support/substitute-paths/main_test.go
@@ -0,0 +1,35 @@
+package main
+
+import (
+	"testing"
+)
+
+var testTable = map[string]string{
+	"a":   "/bin/a",
+	"xa":  "/bin/xa",
+	"ax":  "/bin/ax",
+	"a.b": "a.b",
+}
+
+func TestReplace(t *testing.T) {
+	source := `
+#! /usr/bin/env a
+/bin/a bin/a
+/usr/bin/xa /var/usr/bin/xa
+/bin/env ax
+/bin/a-b /bin/a.b
+`
+	expected := `
+#! /bin/a
+/bin/a bin/a
+/bin/xa /var/bin/xa
+/bin/ax
+/bin/a-b a.b
+`
+	replace := makeReplacer(BinPattern, testTable)
+	actual := string(replace([]byte(source)))
+	if expected != actual {
+		t.Errorf("\nEXPECTED%s\nACTUAL%s", expected, actual)
+		t.FailNow()
+	}
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79a2afba643a..7a6711f4dc37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -328,6 +328,8 @@ with pkgs;
 
   substituteAllFiles = callPackage ../build-support/substitute-files/substitute-all-files.nix { };
 
+  substitute-paths = callPackage ../build-support/substitute-paths { };
+
   replaceDependency = callPackage ../build-support/replace-dependency.nix { };
 
   nukeReferences = callPackage ../build-support/nuke-references/default.nix { };
