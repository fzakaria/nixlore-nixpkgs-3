From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: set reloadIfChanged to true
Date: Sun, 02 Sep 2018 00:38:10 +0000
Message-ID: <45924.patch.fe8ec4087bd0@nixpkgs.nixlore.dev>
In-Reply-To: <45924@nixpkgs.nixlore.dev>
References: <45924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45924/commits/fe8ec4087bd0d818d4c734499ab048172fda4045
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will trigger the reload instead of restart command if a definition
changes, which is much more desireable for a routing daemon.
---
 nixos/modules/services/networking/bird.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index 9f08cc0a79ed..555733aab7c0 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -44,6 +44,7 @@ let
         systemd.services.${variant} = {
           description = "BIRD Internet Routing Daemon (${descr})";
           wantedBy = [ "multi-user.target" ];
+          reloadIfChanged = true;
           serviceConfig = {
             Type = "forking";
             Restart = "on-failure";
