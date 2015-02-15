From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] LOLcode(version 0.10.5): New Package
Date: Sun, 15 Feb 2015 11:02:58 +0000
Message-ID: <6356.patch.71299b912066@nixpkgs.nixlore.dev>
In-Reply-To: <6356@nixpkgs.nixlore.dev>
References: <6356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6356/commits/71299b91206687bb426e13c9cc4c09e561ff1b36
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LOLcode is an esoteric programming language, composed of LOLspeaks.
---
 .../interpreters/lolcode/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/interpreters/lolcode/default.nix

diff --git a/pkgs/development/interpreters/lolcode/default.nix b/pkgs/development/interpreters/lolcode/default.nix
new file mode 100644
index 000000000000..6f7330eed673
--- /dev/null
+++ b/pkgs/development/interpreters/lolcode/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, pkgconfig, doxygen, cmake }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+
+  name = "lolcode-${version}";
+  version = "0.10.5";
+
+  src = fetchurl {
+    url = "https://github.com/justinmeza/lci/archive/v${version}.tar.gz";
+    sha256 = "0g6k1jxnvgjxyidrvgk8pdb8y8mai456j9zpzmvhm6fr22c4skrc";
+  };
+
+  buildInputs = [ pkgconfig doxygen cmake ];
+
+  # Maybe it clashes with lci scientific logic software package...
+  postInstall = "mv $out/bin/lci $out/bin/lolcode-lci";
+
+  meta = {
+    homepage = http://lolcode.org;
+    description = "An esoteric programming language";
+    longDescription = ''
+      LOLCODE is a funny esoteric  programming language, a bit Pascal-like,
+      whose keywords are LOLspeak.
+    '';
+    license = licenses.gpl3;
+    maintainers = [ maintainers.AndersonTorres ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b7c1bce5941..e773805ec433 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4273,6 +4273,8 @@ let
 
   kona = callPackage ../development/interpreters/kona {};
 
+  lolcode = callPackage ../development/interpreters/lolcode { };
+
   love = callPackage ../development/interpreters/love {lua=lua5_1;};
   love_luajit = callPackage ../development/interpreters/love {lua=luajit;};
   love_0_9 = callPackage ../development/interpreters/love/0.9.nix { };
