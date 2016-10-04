From: "Andrew Scott" <andj.scott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix.optimise.dates should be list
Date: Tue, 04 Oct 2016 10:45:17 +0000
Message-ID: <19217.patch.05b7aaae74f9@nixpkgs.nixlore.dev>
In-Reply-To: <19217@nixpkgs.nixlore.dev>
References: <19217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19217/commits/05b7aaae74f932d483d14fa29aa4807f2005a2e3
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-optimise.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
index fea322a68f8e..87ce05c5a11b 100644
--- a/nixos/modules/services/misc/nix-optimise.nix
+++ b/nixos/modules/services/misc/nix-optimise.nix
@@ -21,7 +21,7 @@ in
       };
 
       dates = mkOption {
-        default = "03:45";
+        default = ["03:45"];
         type = types.listOf types.str;
         description = ''
           Specification (in the format described by
