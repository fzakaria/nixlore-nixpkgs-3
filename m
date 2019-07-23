From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] attempt to fix nixos tests (crude first version)
Date: Tue, 23 Jul 2019 20:12:56 +0000
Message-ID: <65314.patch.b6ff51e18cd3@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314/commits/b6ff51e18cd328dcef5f0c7f4095d6b452809eb1
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 767068771036..e33ee8c6ba7d 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -188,6 +188,7 @@ in rec {
             networking.hostName = "client";
             nix.readOnlyStore = false;
             virtualisation.writableStore = false;
+            system.stateVersion = "19.09"; # TODO: determine automatically
           }
         ];
 
