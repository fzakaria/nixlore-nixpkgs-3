From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/55] emacs-packages: Remove rainbow-delimiters from old emacs package infrastructure
Date: Wed, 07 Aug 2019 22:57:58 +0000
Message-ID: <66301.patch.3e81a52ffb3e@nixpkgs.nixlore.dev>
In-Reply-To: <66301@nixpkgs.nixlore.dev>
References: <66301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66301/commits/3e81a52ffb3e1cbd401de6f91754fd52b7d08a41
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rainbow-delimiters/default.nix            | 23 -------------------
 1 file changed, 23 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix b/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix
deleted file mode 100644
index 2b4223cdc1fd..000000000000
--- a/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-let version = "1.3.13";
-
-in stdenv.mkDerivation {
-  name = "emacs-rainbow-delimiters-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/jlr/rainbow-delimiters/archive/${version}.tar.gz";
-    sha256 = "075j3nsk4jm0rs5671n28c1wksrfbvpl9a4f89kzcd7sk1h6ncvl";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L . --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-  '';
-}
