From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Move pyenv
Date: Fri, 11 Sep 2015 00:36:16 +0000
Message-ID: <9784.patch.74c5bb39138e@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/74c5bb39138e3bf01563fdd49e0e2e43963c4cbc
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyenv/default.nix          | 24 -------------------
 1 file changed, 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyenv/default.nix

diff --git a/pkgs/development/python-modules/pyenv/default.nix b/pkgs/development/python-modules/pyenv/default.nix
deleted file mode 100644
index 94c1f96de2c3..000000000000
--- a/pkgs/development/python-modules/pyenv/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl }:
-stdenv.mkDerivation rec {
-    name = "pyenv-${version}";
-    version = "20150901";
-
-    src = fetchurl {
-        url = "https://github.com/yyuu/pyenv/archive/v${version}.tar.gz";
-        sha256 = "1vmhk4sc8sgwbfwzypj4bbfmxk37g83a2mmzwa4n6z5li7nbik4d";
-    };
-
-    phases = "unpackPhase installPhase";
-
-    installPhase = ''
-      copy() {
-          mkdir -p $out/share/
-          cp -r $@ $out/share/
-      }
-
-      copy bin libexec completions plugins pyenv.d
-
-      mkdir -p $out/bin/
-      ln -s ../share/libexec/pyenv $out/bin/pyenv
-    '';
-}
