From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] strongswan-swanctl: don't generate options for charon
Date: Sat, 05 Aug 2017 13:07:20 +0000
Message-ID: <27958.patch.7c94804680e6@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958/commits/7c94804680e6a40ddb4e2ef8039cede241a8b647
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the number of options from 1152 to 756.
---
 .../networking/strongswan-swanctl/strongswan-params.nix        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/strongswan-params.nix b/nixos/modules/services/networking/strongswan-swanctl/strongswan-params.nix
index 90828642da0a..249aa22b29ed 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/strongswan-params.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/strongswan-params.nix
@@ -28,7 +28,8 @@ in {
     '';
   };
 
-  charon = charonParams;
+  # Since we only use charon-systemd we don't need to generate options for charon.
+  # charon = charonParams;
 
   charon-nm = {
     ca_dir = mkStrParam "<default>" ''
