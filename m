From: "Svend Sorensen" <svend@ciffer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-pdf-tools: Move packages to packageRequires
Date: Fri, 08 Jan 2016 22:20:05 +0000
Message-ID: <12252.patch.5e775696d0e2@nixpkgs.nixlore.dev>
In-Reply-To: <12252@nixpkgs.nixlore.dev>
References: <12252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12252/commits/5e775696d0e2d097b365162d855a0271239b75bd
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the Emacs packages to packageRequires so that they get installed.
---
 pkgs/top-level/emacs-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 3eff50bd4e0b..141f11754ce5 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -103,9 +103,10 @@ let
       rev = "v${version}";
       sha256 = "19sy49r3ijh36m7hl4vspw5c4i8pnfqdn4ldm2sqchxigkw56ayl";
     };
-    buildInputs = with external; [ autoconf automake libpng zlib poppler pkgconfig ] ++ [ tablist let-alist ];
+    buildInputs = with external; [ autoconf automake libpng zlib poppler pkgconfig ];
     preBuild = "make server/epdfinfo";
     fileSpecs = [ "lisp/pdf-*.el" "server/epdfinfo" ];
+    packageRequires = [ tablist let-alist ];
     meta = {
       description = "Emacs support library for PDF files";
       license = gpl3;
