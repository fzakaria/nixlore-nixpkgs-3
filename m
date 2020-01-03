From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pam: remove unused ftp service
Date: Fri, 03 Jan 2020 15:26:09 +0000
Message-ID: <76885.patch.9458ec4115f0@nixpkgs.nixlore.dev>
In-Reply-To: <76885@nixpkgs.nixlore.dev>
References: <76885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76885/commits/9458ec4115f07af4f7e314ce66873a2e89210153
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vsftpd is the only ftp server module and defines its own pam service.
---
 nixos/modules/security/pam.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 782716e51973..9a82e3b71cd8 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -777,7 +777,6 @@ in
           '';
 
         # Most of these should be moved to specific modules.
-        ftp = {};
         i3lock = {};
         i3lock-color = {};
         vlock = {};
