From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromium: don't sed pdfium past version 58
Date: Mon, 29 May 2017 02:58:26 +0000
Message-ID: <26200.patch.b746b4e1efc2@nixpkgs.nixlore.dev>
In-Reply-To: <26200@nixpkgs.nixlore.dev>
References: <26200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26200/commits/b746b4e1efc2c6662667a9e68265c42cf10a81a9
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In chromium >= 52, we modified third_party/pdfium/xfa/fxbarcode/utils.h in-place using sed; however, in version 58, that file disappeared
---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index dac821a4898f..8748c8fce4af 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -130,7 +130,7 @@ let
       }' gpu/config/gpu_control_list.cc
 
       patchShebangs .
-    '' + optionalString (versionAtLeast version "52.0.0.0") ''
+    '' + optionalString (versionAtLeast version "52.0.0.0" && !(versionAtLeast version "58.0.0.0")) ''
       sed -i -re 's/([^:])\<(isnan *\()/\1std::\2/g' \
         third_party/pdfium/xfa/fxbarcode/utils.h
     '';
