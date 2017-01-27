From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu: Add home
Date: Fri, 27 Jan 2017 00:48:41 +0000
Message-ID: <22187.patch.4ec8ee52e69e@nixpkgs.nixlore.dev>
In-Reply-To: <22187@nixpkgs.nixlore.dev>
References: <22187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22187/commits/4ec8ee52e69e32d5b674556c99d8f2f2ac4f15a8
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/default.nix | 4 ++++
 target/.history                             | 1 +
 2 files changed, 5 insertions(+)
 create mode 100644 target/.history

diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
index 657f5274d000..7621aa82bc75 100644
--- a/pkgs/development/compilers/zulu/default.nix
+++ b/pkgs/development/compilers/zulu/default.nix
@@ -56,6 +56,10 @@ in stdenv.mkDerivation rec {
 
   rpath = stdenv.lib.strings.makeLibraryPath libraries;
 
+  passthru = {
+    home = "${zulu}";
+  };
+
   meta = with stdenv.lib; {
     homepage = https://www.azul.com/products/zulu/;
     license = licenses.gpl2;
diff --git a/target/.history b/target/.history
new file mode 100644
index 000000000000..a3abe50906e1
--- /dev/null
+++ b/target/.history
@@ -0,0 +1 @@
+exit
