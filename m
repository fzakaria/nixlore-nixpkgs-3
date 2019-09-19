From: "Craige McWhirter" <craige@mcwhirter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Moved goPackagePath into the derivation
Date: Thu, 19 Sep 2019 03:41:03 +0000
Message-ID: <69074.patch.32144013c0e1@nixpkgs.nixlore.dev>
In-Reply-To: <69074@nixpkgs.nixlore.dev>
References: <69074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69074/commits/32144013c0e1ad77af9dc0feefd1b51e5548c7ac
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/buildkite-agent-metrics/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix b/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
index 924e599d5dfe..76776b87b5c6 100644
--- a/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
+++ b/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
@@ -1,14 +1,10 @@
 { lib, go, buildGoPackage, fetchFromGitHub }:
 
-let
-  goPackagePath = "github.com/buildkite/buildkite-agent-metrics";
-in
 buildGoPackage rec {
   pname = "buildkite-agent-metrics";
   version = "5.1.0";
   goDeps = ./deps.nix;
-
-  inherit goPackagePath;
+  goPackagePath = "github.com/buildkite/buildkite-agent-metrics";
 
   preBuild = ''
     rm -rf go/src/${goPackagePath}/vendor
