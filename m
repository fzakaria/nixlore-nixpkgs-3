From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjdns: bumped, build system is now nodejs based
Date: Sun, 23 Mar 2014 01:40:17 +0000
Message-ID: <2004.patch.cc703adcfdaa@nixpkgs.nixlore.dev>
In-Reply-To: <2004@nixpkgs.nixlore.dev>
References: <2004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2004/commits/cc703adcfdaa6e649a483b30e5085df55505a113
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cjdns/builder.sh  |  9 +++++++++
 pkgs/tools/networking/cjdns/default.nix | 17 ++++++-----------
 2 files changed, 15 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/tools/networking/cjdns/builder.sh

diff --git a/pkgs/tools/networking/cjdns/builder.sh b/pkgs/tools/networking/cjdns/builder.sh
new file mode 100644
index 000000000000..c8b87b4f5582
--- /dev/null
+++ b/pkgs/tools/networking/cjdns/builder.sh
@@ -0,0 +1,9 @@
+source $stdenv/setup
+
+unpackPhase
+cd git-export
+
+./do
+
+mkdir -p $out/bin
+cp cjdroute $out/bin
diff --git a/pkgs/tools/networking/cjdns/default.nix b/pkgs/tools/networking/cjdns/default.nix
index b42f202099b1..7d19d24e456c 100644
--- a/pkgs/tools/networking/cjdns/default.nix
+++ b/pkgs/tools/networking/cjdns/default.nix
@@ -1,25 +1,20 @@
-{ stdenv, fetchgit, cmake }:
+{ stdenv, fetchgit, nodejs }:
 
 let
-  rev = "f7b02ac0cc";
+  rev = "58b49ac2149fa9c120beb35c7d665bd9bbb313d2";
 in
 stdenv.mkDerivation {
   name = "cjdns-20130620-${stdenv.lib.strings.substring 0 7 rev}";
 
   src = fetchgit {
-    url = "https://github.com/cjdelisle/cjdns.git";
+    url = "git://github.com/cjdelisle/cjdns.git";
     inherit rev;
-    sha256 = "1580a62yhph62nv7q2jdqrbkyk9a9g5i17snibkxyykc7rili5zq";
+    sha256 = "1bg46pswfv534z99dg515r4yz4icvzbc6lzva5my0z8w4frrh25a";
   };
 
-  preConfigure = ''
-    sed -i -e '/toolchain.*CACHE/d' CMakeLists.txt
-  '';
+  buildInputs = [ nodejs ];
 
-  doCheck = true;
-  checkPhase = "ctest";
-
-  buildInputs = [ cmake ];
+  builder = ./builder.sh;
 
   meta = {
     homepage = https://github.com/cjdelisle/cjdns;
