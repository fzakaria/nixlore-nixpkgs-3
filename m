From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] Build aliases based on the previous set including all-packages, instead of only using all-packages.
Date: Thu, 17 Mar 2016 21:36:03 +0000
Message-ID: <14000.patch.f8dedbb10108@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/f8dedbb10108898672dce84386b4c9f675c3a82a
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 0e9f7ecf056f..ae0d38fc7afb 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -126,13 +126,13 @@ let
       selfArgs = topLevelArguments // { inherit pkgsWithOverrides; };
       self = (import ./all-packages.nix selfArgs) self pkgs;
 
-      aliases = import ./aliases.nix self;
+      aliases = super: import ./aliases.nix super;
 
       pkgs_2 = stdenvAdapters;
       pkgs_3 = pkgs_2 // trivialBuilders;
       pkgs_4 = pkgs_3 // stdenvDefault;
       pkgs_5 = pkgs_4 // self;
-      pkgs_6 = pkgs_5 // aliases;
+      pkgs_6 = pkgs_5 // aliases pkgs_5;
 
       pkgs_7 = pkgs_6 // overrider pkgs pkgs_6;
 
