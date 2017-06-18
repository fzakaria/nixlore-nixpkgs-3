From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Cockroach v1.0.2
Date: Sun, 18 Jun 2017 00:48:19 +0000
Message-ID: <26684.patch.6385ef9933c0@nixpkgs.nixlore.dev>
In-Reply-To: <26684@nixpkgs.nixlore.dev>
References: <26684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26684/commits/6385ef9933c085cb6417948f9fd463a29366c550
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      |  1 +
 pkgs/servers/sql/cockroachdb/default.nix | 63 +++++++++++---------
 pkgs/servers/sql/cockroachdb/nix.patch   | 74 ++++++++++++++++++++++++
 3 files changed, 110 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/servers/sql/cockroachdb/nix.patch

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d4f9d1c31a8e..f5541676b6e0 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -389,6 +389,7 @@
   np = "Nicolas Pouillard <np.nix@nicolaspouillard.fr>";
   nslqqq = "Nikita Mikhailov <nslqqq@gmail.com>";
   nthorne = "Niklas Thörne <notrupertthorne@gmail.com>";
+  nyarly = "Judson Lester <nyarly@gmail.com>";
   obadz = "obadz <obadz-nixos@obadz.com>";
   ocharles = "Oliver Charles <ollie@ocharles.org.uk>";
   odi = "Oliver Dunkl <oliver.dunkl@gmail.com>";
diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index 01f92dfa2b99..1bb4220cb302 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -1,42 +1,49 @@
-{ stdenv, buildGoPackage, fetchurl, cmake, xz, which }:
+{ stdenv, fetchFromGitHub, gcc, go, which, cmake }:
 
-buildGoPackage rec {
+stdenv.mkDerivation rec {
   name = "cockroach-${version}";
   version = "v1.0.2";
 
-  goPackagePath = "github.com/cockroachdb/cockroach";
-
-  src = fetchurl {
-    url = "https://binaries.cockroachdb.com/cockroach-${version}.src.tgz";
-    sha256 = "0xq5lg9a2lxn89lilq3zzcd4kph0a5sga3b5bb9xv6af87igy6zp";
+  src = fetchFromGitHub {
+    name = "cockroach-${version}-src";
+    owner = "cockroachdb";
+    repo = "cockroach";
+    rev = "refs/tags/" + version;
+    sha256 = "1r5dq2q5d1nsvwq7g58ril3976h8p1hclb9sgx02sph9ca6drjak";
+    fetchSubmodules = true;
   };
 
-  buildInputs = [ cmake xz which ];
-
-  buildPhase =
-    ''
-      cd $NIX_BUILD_TOP/go/src/${goPackagePath}
-      patchShebangs ./
-      make buildoss
-      cd src/${goPackagePath}
-      for asset in man autocomplete; do
-        ./cockroach gen $asset
-      done
-    '';
-
-  installPhase =
-    ''
-      mkdir -p $bin/{bin,share,etc/bash_completion.d}
-      mv cockroach $bin/bin
-      mv man $bin/share
-      mv cockroach.bash $bin/etc/bash_completion.d
-    '';
+  buildRev = "9e3606bd2863ce7a460fd0c842414673d62f0533";
+
+  buildInputs = [ gcc go which cmake ];
+
+  patches = [./nix.patch];
+
+  dontMakeSourcesWritable = true;
+  sourceRoot = "./src/github.com/cockroachdb/cockroach";
+  postUnpack = ''
+    mkdir -p src/github.com/cockroachdb/
+    chmod -R u+w src
+    chmod -R u+w cockroach-${version}-src
+    mv cockroach-${version}-src src/github.com/cockroachdb/cockroach
+  '';
+
+  buildPhase = ''
+    export GOPATH=$NIX_BUILD_TOP
+    make build
+  '';
+  dontUseCmakeConfigure = true;
+
+  postInstall = ''
+    mkdir $out/bin
+    cp $GOPATH/bin/* $out/bin
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://www.cockroachlabs.com;
     description = "A scalable, survivable, strongly-consistent SQL database";
     license = licenses.asl20;
     platforms = [ "x86_64-linux" ];
-    maintainers = [ maintainers.rushmorem ];
+    maintainers = [ maintainers.rushmorem maintainers.nyarly ];
   };
 }
diff --git a/pkgs/servers/sql/cockroachdb/nix.patch b/pkgs/servers/sql/cockroachdb/nix.patch
new file mode 100644
index 000000000000..f294b460f359
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/nix.patch
@@ -0,0 +1,74 @@
+diff --git a/Makefile b/Makefile
+index 3d71996bc..95d3d2151 100644
+--- a/Makefile
++++ b/Makefile
+@@ -114,16 +114,16 @@ build buildoss: BUILDMODE = build -i -o cockroach$(SUFFIX)$$($(XGO) env GOEXE)
+ 
+ # The build.utcTime format must remain in sync with TimeFormat in pkg/build/info.go.
+ build buildoss install: override LINKFLAGS += \
+-	-X "github.com/cockroachdb/cockroach/pkg/build.tag=$(shell cat .buildinfo/tag)" \
+-	-X "github.com/cockroachdb/cockroach/pkg/build.utcTime=$(shell date -u '+%Y/%m/%d %H:%M:%S')" \
+-	-X "github.com/cockroachdb/cockroach/pkg/build.rev=$(shell cat .buildinfo/rev)"
++	-X "github.com/cockroachdb/cockroach/pkg/build.tag=$(version)" \
++	-X "github.com/cockroachdb/cockroach/pkg/build.utcTime='70/01/01\ Jan:01:0'" \
++	-X "github.com/cockroachdb/cockroach/pkg/build.rev=$(buildRev)"
+ 
+ # Note: We pass `-v` to `go build` and `go test -i` so that warnings
+ # from the linker aren't suppressed. The usage of `-v` also shows when
+ # dependencies are rebuilt which is useful when switching between
+ # normal and race test builds.
+ .PHONY: build buildoss install
+-build buildoss install: $(C_LIBS) $(CGO_FLAGS_FILES) $(BOOTSTRAP_TARGET) .buildinfo/tag .buildinfo/rev
++build buildoss install: $(C_LIBS) $(CGO_FLAGS_FILES) $(BOOTSTRAP_TARGET)
+ 	 $(XGO) $(BUILDMODE) -v $(GOFLAGS) -tags '$(TAGS)' -ldflags '$(LINKFLAGS)' $(BUILDTARGET)
+ 
+ .PHONY: start
+@@ -264,24 +264,7 @@ $(ARCHIVE): $(ARCHIVE).tmp
+ # TODO(benesch): Make this recipe use `git ls-files --recurse-submodules`
+ # instead of scripts/ls-files.sh once Git v2.11 is widely deployed.
+ .INTERMEDIATE: $(ARCHIVE).tmp
+-$(ARCHIVE).tmp: ARCHIVE_BASE = cockroach-$(shell cat .buildinfo/tag)
+-$(ARCHIVE).tmp: .buildinfo/tag .buildinfo/rev
++$(ARCHIVE).tmp: ARCHIVE_BASE = cockroach-$$version
++$(ARCHIVE).tmp:
+ 	scripts/ls-files.sh | $(TAR) -cf $@ -T - $(TAR_XFORM_FLAG),^,$(ARCHIVE_BASE)/src/github.com/cockroachdb/cockroach/, $^
+ 	(cd build/archive/contents && $(TAR) -rf ../../../$@ $(TAR_XFORM_FLAG),^,$(ARCHIVE_BASE)/, *)
+-
+-.buildinfo:
+-	@mkdir -p $@
+-
+-.buildinfo/tag: | .buildinfo
+-	@{ git describe --tags --exact-match 2> /dev/null || git rev-parse --short HEAD; } | tr -d \\n > $@
+-	@git diff-index --quiet HEAD || echo -dirty >> $@
+-
+-.buildinfo/rev: | .buildinfo
+-	@git rev-parse HEAD > $@
+-
+-ifneq ($(GIT_DIR),)
+-# If we're in a Git checkout, we update the buildinfo information on every build
+-# to keep it up-to-date.
+-.buildinfo/tag: .ALWAYS_REBUILD
+-.buildinfo/rev: .ALWAYS_REBUILD
+-endif
+diff --git a/build/common.mk b/build/common.mk
+index ac8fb0841..647b0917d 100644
+--- a/build/common.mk
++++ b/build/common.mk
+@@ -32,7 +32,7 @@ PKG_ROOT := $(REPO_ROOT)/pkg
+ UI_ROOT  := $(PKG_ROOT)/ui
+ 
+ # Ensure we have an unambiguous GOPATH.
+-export GOPATH := $(realpath $(ORG_ROOT)/../../..)
++#export GOPATH := $(realpath $(ORG_ROOT)/../../..)
+ #                                       ^  ^  ^~ GOPATH
+ #                                       |  |~ GOPATH/src
+ #                                       |~ GOPATH/src/github.com
+@@ -71,7 +71,7 @@ ifeq ($(SHELL),)
+ $(error bash is required)
+ endif
+ 
+-GIT_DIR := $(shell git rev-parse --git-dir 2> /dev/null)
++#GIT_DIR := $(shell git rev-parse --git-dir 2> /dev/null)
+ 
+ # make-lazy converts a recursive variable, which is evaluated every time it's
+ # referenced, to a lazy variable, which is evaluated only the first time it's
