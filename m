From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Remove obsolete flycheck version.
Date: Sat, 07 May 2016 20:11:58 +0000
Message-ID: <15295.patch.24da619b4f85@nixpkgs.nixlore.dev>
In-Reply-To: <15295@nixpkgs.nixlore.dev>
References: <15295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15295/commits/24da619b4f85f90d562c534a76bedd91d11ab7e7
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/flycheck/default.nix  | 32 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 34 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs-modes/flycheck/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/flycheck/default.nix b/pkgs/applications/editors/emacs-modes/flycheck/default.nix
deleted file mode 100644
index 2a3c43828363..000000000000
--- a/pkgs/applications/editors/emacs-modes/flycheck/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchFromGitHub, emacs, let-alist, dash, texinfo }:
-
-stdenv.mkDerivation rec {
-  name = "flycheck-0.22-64-g90dbc2d";
-
-  src = fetchFromGitHub {
-    owner = "flycheck";
-    repo = "flycheck";
-    rev = "90dbc2d";
-    sha256 = "08bg4jps6hjldbcrvqarrwdv4xzirm5pns5s0331wm0sc47yvbli";
-  };
-
-  buildInputs = [ emacs texinfo ];
-
-  buildPhase = ''
-    emacs -L ${let-alist}/share/emacs/site-lisp -L ${dash}/share/emacs/site-lisp --batch -f batch-byte-compile flycheck.el
-    makeinfo --force --no-split -o doc/flycheck.info doc/flycheck.texi
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp $out/share/info
-    mv flycheck.el flycheck.elc $out/share/emacs/site-lisp/
-    mv "doc/"*.info $out/share/info/
-  '';
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Modern on-the-fly syntax checking for GNU Emacs";
-    license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [ simons ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 479c5f941daa..d86875c4668b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12262,8 +12262,6 @@ in
 
     ess = callPackage ../applications/editors/emacs-modes/ess { };
 
-    flycheck = callPackage ../applications/editors/emacs-modes/flycheck { };
-
     flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
 
     gh = callPackage ../applications/editors/emacs-modes/gh { };
