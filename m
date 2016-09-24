From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] emacs-apel: 10.8 -> 20160427.152
Date: Sat, 24 Sep 2016 00:35:35 +0000
Message-ID: <18907.patch.86440f7d22a8@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/86440f7d22a846f070e7c94925935f7dc4846422
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 1b08180ecf15..7bcee175c363 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,29 +151,6 @@ let
     };
   };
 
-  apel = melpaBuild rec {
-    pname = "apel";
-    version = "10.8";
-    src = fetchFromGitHub {
-      owner  = "wanderlust";
-      repo   = pname;
-      rev    = "8402e59eadb580f59969114557b331b4d9364f95";
-      sha256 = "0sdxnf4b8rqs1cbjxh23wvxmj7ll3zddv8yfdgif6zmgyy8xhc9m";
-    };
-    files = [
-      "alist.el" "apel-ver.el" "broken.el" "calist.el"
-      "emu.el" "filename.el" "install.el" "inv-23.el" "invisible.el"
-      "mcharset.el" "mcs-20.el" "mcs-e20.el" "mule-caesar.el"
-      "path-util.el" "pccl-20.el" "pccl.el" "pces-20.el" "pces-e20.el"
-      "pces.el" "pcustom.el" "poe.el" "poem-e20.el" "poem-e20_3.el"
-      "poem.el" "product.el" "pym.el" "richtext.el" "static.el"
-    ];
-    meta = {
-      description = "A Portable Emacs Library";
-      license = gpl3Plus; # probably
-    };
-  };
-
   autotetris = melpaBuild {
     pname = "autotetris-mode";
     version = "20141114.846";
