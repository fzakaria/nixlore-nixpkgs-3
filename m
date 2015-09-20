From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitit: Remove staticDir and templatesDir
Date: Sun, 20 Sep 2015 16:39:52 +0000
Message-ID: <9962.patch.de4b2bc7074c@nixpkgs.nixlore.dev>
In-Reply-To: <9962@nixpkgs.nixlore.dev>
References: <9962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9962/commits/de4b2bc7074c06843d76d7724955259f1dabc56a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as these cannot be overridden if specified here.
---
 nixos/modules/services/misc/gitit.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitit.nix b/nixos/modules/services/misc/gitit.nix
index 8e9e761b6092..79fc85f854ee 100644
--- a/nixos/modules/services/misc/gitit.nix
+++ b/nixos/modules/services/misc/gitit.nix
@@ -643,8 +643,6 @@ in
 
     services.gitit = {
       haskellPackages = mkDefault pkgs.haskellPackages;
-      staticDir = gititShared + "/data/static";
-      templatesDir = gititShared + "/data/templates";
       plugins = [ ];
     };
 
