From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pam: remove cups service
Date: Fri, 03 Jan 2020 15:26:08 +0000
Message-ID: <76885.patch.2591fc7ede5a@nixpkgs.nixlore.dev>
In-Reply-To: <76885@nixpkgs.nixlore.dev>
References: <76885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76885/commits/2591fc7ede5a5442d577509e8bb78455b982e91c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cups module itself already defines this.
---
 nixos/modules/security/pam.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 1085501e8597..782716e51973 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -777,7 +777,6 @@ in
           '';
 
         # Most of these should be moved to specific modules.
-        cups = {};
         ftp = {};
         i3lock = {};
         i3lock-color = {};
