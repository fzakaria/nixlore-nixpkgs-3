From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-combined: Remove unused value `allSupportedNixpkgs`.
Date: Tue, 21 Apr 2020 14:45:05 +0000
Message-ID: <85685.patch.1da6613de14e@nixpkgs.nixlore.dev>
In-Reply-To: <85685@nixpkgs.nixlore.dev>
References: <85685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85685/commits/1da6613de14e192d8c7f477779ec25e187ee5ec0
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was made obsolete by commit

    2de3caf0 -  nixos/release-combined.nix: List constituents of the 'tested' job by name

see also https://github.com/NixOS/nixpkgs/commit/f996744fd32f255b7fd33d9e83d9ef688097b367#r38642487.
---
 nixos/release-combined.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 87783c660953..f4f99e71a90c 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -20,11 +20,6 @@ let
       else pkgs.lib.mapAttrs (n: v: removeMaintainers v) set
     else set;
 
-  allSupportedNixpkgs = builtins.removeAttrs (removeMaintainers (import ../pkgs/top-level/release.nix {
-    supportedSystems = supportedSystems ++ limitedSupportedSystems;
-    nixpkgs = nixpkgsSrc;
-  })) [ "unstable" ];
-
 in rec {
 
   nixos = removeMaintainers (import ./release.nix {
