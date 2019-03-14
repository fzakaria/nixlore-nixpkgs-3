From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] libreoffice-still: replace with libreoffice-fresh which has actually reached the Still stage
Date: Thu, 14 Mar 2019 21:25:16 +0000
Message-ID: <57667.patch.bb748b4f2814@nixpkgs.nixlore.dev>
In-Reply-To: <57667@nixpkgs.nixlore.dev>
References: <57667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57667/commits/bb748b4f28142a308b765bff37c59ddff2f190e9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e812c38c2d4a..d659ed809ecf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17399,10 +17399,12 @@ with pkgs;
   libreoffice-unwrapped =callPackage ../applications/office/libreoffice
   (libreoffice-args // {
   });
-  libreoffice-still-unwrapped =callPackage ../applications/office/libreoffice/still.nix
-  (libreoffice-args // {
-      poppler = poppler_0_61;
-  });
+  # vulnerable and EOL; Fresh has already become Still anyway
+  #libreoffice-still-unwrapped =callPackage ../applications/office/libreoffice/still.nix
+  #(libreoffice-args // {
+  #    poppler = poppler_0_61;
+  #});
+  libreoffice-still-unwrapped = libreoffice-unwrapped;
 
   libreoffice-fresh = lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
     libreoffice = libreoffice-unwrapped;
