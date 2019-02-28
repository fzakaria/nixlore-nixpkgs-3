From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Luksroot: yubikey redone optionalString
Date: Thu, 28 Feb 2019 23:56:45 +0000
Message-ID: <56551.patch.ce743edc4b42@nixpkgs.nixlore.dev>
In-Reply-To: <56551@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551/commits/ce743edc4b42d2346d774861591ebb081c86f820
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index aa4a5f8abcce..9e0ea59e5a02 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -50,6 +50,7 @@ let
         return 0
     }
 
+    ${optionalString luks.yubikeySupport ''
     wait_yubikey() {
         local secs="''${1:-10}"
 
@@ -76,6 +77,7 @@ let
         fi
         return 0
     }
+    ''}
   '';
 
   preCommands = ''
@@ -179,7 +181,7 @@ let
         ''}
     }
 
-    ${if luks.yubikeySupport && (yubikey != null) then ''
+    ${optionalString (luks.yubikeySupport && (yubikey != null)) ''
     # Yubikey
     rbtohex() {
         ( od -An -vtx1 | tr -d ' \n' )
@@ -283,7 +285,10 @@ let
             open_normally
         fi
     }
+    ''}
 
+
+    ${if luks.yubikeySupport && (yubikey != null) then ''
     open_yubikey
     '' else ''
     open_normally
