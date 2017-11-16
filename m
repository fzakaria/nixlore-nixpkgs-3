From: "Mekeor Melire" <mekeor.melire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mu: correctly install mu4e by moving it to emacs' load-path.
Date: Thu, 16 Nov 2017 00:47:17 +0000
Message-ID: <31722.patch.20206bb1e260@nixpkgs.nixlore.dev>
In-Reply-To: <31722@nixpkgs.nixlore.dev>
References: <31722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31722/commits/20206bb1e260464a783abc90e6a8a1ea625f3d02
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mu/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
index d0fd7af12902..5515d10463aa 100644
--- a/pkgs/tools/networking/mu/default.nix
+++ b/pkgs/tools/networking/mu/default.nix
@@ -38,8 +38,14 @@ stdenv.mkDerivation rec {
       --replace "/toys/msg2pdf/msg2pdf" "/bin/msg2pdf"
   '';
 
-  # Install mug and msg2pdf
-  postInstall = stdenv.lib.optionalString withMug ''
+  postInstall = ''
+    # By default, mu4e is installed to share/emacs/site-lisp/mu4e. But even if
+    # we use the --with-lispdir configure flag, "mu4e" will be appended to
+    # that path. That's why it's best to move the emacs-lisp files here.
+    mv $out/share/emacs/site-lisp/mu4e/* $out/share/emacs/site-lisp/
+    rmdir $out/share/emacs/site-lisp/mu4e
+  '' + stdenv.lib.optionalString withMug ''
+    # Install mug and msg2pdf
     for f in msg2pdf mug ; do
       install -m755 toys/$f/$f $out/bin/$f
     done
