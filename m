From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: gummiboot: change default to 1000 if boot.loader.timeout is null
Date: Wed, 14 Jan 2015 19:52:26 +0000
Message-ID: <5772.patch.da51eee05c9b@nixpkgs.nixlore.dev>
In-Reply-To: <5772@nixpkgs.nixlore.dev>
References: <5772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5772/commits/da51eee05c9bcea8b76980b97d334ca187ab79ac
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When gummiboot.timeout == null, the menu will still be skipped.
When gummiboot.timeout == 0, the menu will also be skipped.
The only way to show the menu 'indefinitely' is to show it a long time.
---
 nixos/modules/system/boot/loader/gummiboot/gummiboot.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/gummiboot/gummiboot.nix b/nixos/modules/system/boot/loader/gummiboot/gummiboot.nix
index b1ecbb8141fc..4dcf5ffbf13f 100644
--- a/nixos/modules/system/boot/loader/gummiboot/gummiboot.nix
+++ b/nixos/modules/system/boot/loader/gummiboot/gummiboot.nix
@@ -31,9 +31,7 @@ in {
     };
 
     timeout = mkOption {
-      default = if (config.boot.loader.timeout != null) then
-        (if (config.boot.loader.timeout == 0) then null else config.boot.loader.timeout)
-        else config.boot.loader.timeout;
+      default = if config.boot.loader.timeout == null then 1000 else config.boot.loader.timeout;
 
       example = 4;
 
