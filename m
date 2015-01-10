From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] nixos: fix config.fonts.fontconfig.ultimate.allowBitmaps
Date: Sat, 10 Jan 2015 15:14:53 +0000
Message-ID: <5690.patch.87d8deef6c8f@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/87d8deef6c8f4a3a2a149a88d160e1ddb69c22c8
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was incorrectly negated, so that 'allowBitmaps = true'
actually disabled bitmap fonts.
---
 nixos/modules/config/fonts/fontconfig-ultimate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig-ultimate.nix b/nixos/modules/config/fonts/fontconfig-ultimate.nix
index 408d49053dde..853f253ff9bc 100644
--- a/nixos/modules/config/fonts/fontconfig-ultimate.nix
+++ b/nixos/modules/config/fonts/fontconfig-ultimate.nix
@@ -122,7 +122,7 @@ in
           <!DOCTYPE fontconfig SYSTEM "fonts.dtd">
           <fontconfig>
 
-            ${optionalString ultimate.allowBitmaps ''
+            ${optionalString (!ultimate.allowBitmaps) ''
             <!-- Reject bitmap fonts -->
             <selectfont>
               <rejectfont>
