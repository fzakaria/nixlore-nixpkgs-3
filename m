From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go: assume Darwin arch is amd64
Date: Sun, 30 Aug 2015 14:21:16 +0000
Message-ID: <9558.patch.b954146344d3@nixpkgs.nixlore.dev>
In-Reply-To: <9558@nixpkgs.nixlore.dev>
References: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558/commits/b954146344d3dc79e0196fd66caa458a66fd4b2a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i386 is not supported on Darwin and `sysctl` is not currently available in the
Darwin stdenv.
---
 pkgs/development/compilers/go/1.5.nix         |  2 ++
 .../go/assume-darwin-amd64-1.5.patch          | 33 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/compilers/go/assume-darwin-amd64-1.5.patch

diff --git a/pkgs/development/compilers/go/1.5.nix b/pkgs/development/compilers/go/1.5.nix
index 3858d2566f44..dfa5ca700a2a 100644
--- a/pkgs/development/compilers/go/1.5.nix
+++ b/pkgs/development/compilers/go/1.5.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
   patches = [
     ./cacert-1.5.patch
     ./remove-tools-1.5.patch
+  ] ++ lib.optionals stdenv.isDarwin [
+    ./assume-darwin-amd64-1.5.patch
   ];
 
   GOOS = if stdenv.isDarwin then "darwin" else "linux";
diff --git a/pkgs/development/compilers/go/assume-darwin-amd64-1.5.patch b/pkgs/development/compilers/go/assume-darwin-amd64-1.5.patch
new file mode 100644
index 000000000000..b14bd23c6af9
--- /dev/null
+++ b/pkgs/development/compilers/go/assume-darwin-amd64-1.5.patch
@@ -0,0 +1,33 @@
+diff --git a/src/cmd/dist/util.go b/src/cmd/dist/util.go
+index f13210f..8099a26 100644
+--- a/src/cmd/dist/util.go
++++ b/src/cmd/dist/util.go
+@@ -404,9 +404,9 @@ func main() {
+ 	switch gohostos {
+ 	case "darwin":
+ 		// Even on 64-bit platform, darwin uname -m prints i386.
+-		if strings.Contains(run("", CheckExit, "sysctl", "machdep.cpu.extfeatures"), "EM64T") {
+-			gohostarch = "amd64"
+-		}
++		// if strings.Contains(run("", CheckExit, "sysctl", "machdep.cpu.extfeatures"), "EM64T") {
++		gohostarch = "amd64"
++		// }
+ 	case "solaris":
+ 		// Even on 64-bit platform, solaris uname -m prints i86pc.
+ 		out := run("", CheckExit, "isainfo", "-n")
+diff --git a/src/race.bash b/src/race.bash
+index e091736..ee963e7 100755
+--- a/src/race.bash
++++ b/src/race.bash
+@@ -16,9 +16,9 @@ function usage {
+ case $(uname) in
+ "Darwin")
+ 	# why Apple? why?
+-	if sysctl machdep.cpu.extfeatures | grep -qv EM64T; then
++	# if sysctl machdep.cpu.extfeatures | grep -qv EM64T; then
+ 		usage
+-	fi 
++	# fi 
+ 	;;
+ "Linux")
+ 	if [ $(uname -m) != "x86_64" ]; then
