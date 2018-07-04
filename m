From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "pkgs/top-level/release.nix.nix: Use fetchGit if possible"
Date: Wed, 04 Jul 2018 19:55:28 +0000
Message-ID: <43042.patch.fbf93cd61b7a@nixpkgs.nixlore.dev>
In-Reply-To: <43042@nixpkgs.nixlore.dev>
References: <43042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43042/commits/fbf93cd61b7ae9a61c33f9b9e7facfa5799209f6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 67d0a57ef9eedde69192e08db77751c1c1062e0e.

which caused evaluation errors in restricted eval mode, producing:

error: access to URI
'/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-1-lassulus.ewr1.nix.ci' is
forbidden in restricted mode
---
 pkgs/top-level/release.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 4b8d10a48eba..81f0874ca12d 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -8,11 +8,7 @@
 
    $ nix-build pkgs/top-level/release.nix -A coreutils.x86_64-linux
 */
-{ nixpkgs ?
-    if builtins.pathExists ../../.git then
-      fetchGit ../..
-    else
-      { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }
+{ nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }
 , officialRelease ? false
   # The platforms for which we build Nixpkgs.
 , supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
