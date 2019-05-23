From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/80] More musl changes
Date: Thu, 23 May 2019 20:54:23 +0000
Message-ID: <61972.patch.9d27a5f0b6ad@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/9d27a5f0b6ada13fc81aa64bd8d27a0b2057fb66
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 196820ff6d19..aea6f1ad88ef 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -67,14 +67,6 @@ in
         '';
       };
 
-      minimal = mkOption {
-        type = types.boolean;
-        default = false;
-        description = ''
-          Attempt to reduce the amount of built-in packages as much as possible
-        '';
-      };
-
       pathsToLink = mkOption {
         type = types.listOf types.str;
         # Note: We need `/lib' to be among `pathsToLink' for NSS modules
