From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] graphite: remove useless django_tagging override
Date: Tue, 15 Aug 2017 14:21:52 +0000
Message-ID: <28297.patch.dfcd7828e8aa@nixpkgs.nixlore.dev>
In-Reply-To: <28297@nixpkgs.nixlore.dev>
References: <28297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28297/commits/dfcd7828e8aa6f4617518ccb904c032348e0b90e
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/graphite.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index 0153b6ddd297..8566d29d2ae0 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -66,7 +66,6 @@ let
   pythonPackages = pkgs.python27Packages.override {
     overrides = self: super: {
       django = super.django_1_8;
-      django_tagging = super.django_tagging.override { django = self.django; };
     };
   };
 
