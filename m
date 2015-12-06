From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/simp_le: use /var/lib/simp_le as root dir by default
Date: Sun, 06 Dec 2015 16:14:56 +0000
Message-ID: <11506.patch.1641c19d0b36@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506/commits/1641c19d0b367ebe9eca15f269c9f8dbf020c113
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc on NixOS is regenerated on boot and there was movement
towards making it read-only -- so let's keep dynamic state elsewhere.
---
 nixos/modules/services/security/simp_le.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/simp_le.nix b/nixos/modules/services/security/simp_le.nix
index 927359da0d31..31eb89da55c6 100644
--- a/nixos/modules/services/security/simp_le.nix
+++ b/nixos/modules/services/security/simp_le.nix
@@ -97,7 +97,7 @@ in
   options = {
     services.simp_le = {
       directory = mkOption {
-        default = "/etc/ssl";
+        default = "/var/lib/simp_le";
         type = types.str;
         description = ''
           Directory where certs and other state will be stored by default.
