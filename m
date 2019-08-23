From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amazon-init: simplify implementation of isScript
Date: Fri, 23 Aug 2019 13:53:31 +0000
Message-ID: <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
In-Reply-To: <67345@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345/commits/9366c4c826eaaa3fd21910b3ab265c9015a76ee1
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: tomberek <tomberek@users.noreply.github.com>
---
 nixos/modules/virtualisation/amazon-init.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 72c07e652016..738c70525aa7 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -14,12 +14,11 @@ let
 
     isScript() {
         local fn="$1"
-        local fd
-        local magic
+        local fd magic
         exec {fd}< "$fn"
         read -r -n 2 -u "$fd" magic
         exec {fd}<&-
-        if [[ "$magic" =~ \#! ]]; then return 0; else return 1; fi
+        [ "$magic" = \#! ]
     }
 
     if [ -s "$userData" ]; then
@@ -73,4 +72,3 @@ in {
     };
   };
 }
-
