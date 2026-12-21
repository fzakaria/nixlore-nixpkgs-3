From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos/iotop: use iotop-c by default
Date: Mon, 21 Dec 2026 21:34:20 +0000
Message-ID: <605724.patch.426def075e08@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/426def075e08bce5fa9407e94489fe44e26f2a01
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The iotop package is a Python script, which is not safe to use with
NixOS wrappers. Default to iotop-c.
---
 nixos/modules/programs/iotop.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/iotop.nix b/nixos/modules/programs/iotop.nix
index f985a9023862..80877c9db211 100644
--- a/nixos/modules/programs/iotop.nix
+++ b/nixos/modules/programs/iotop.nix
@@ -11,9 +11,9 @@ in
 {
   options = {
     programs.iotop = {
-      enable = lib.mkEnableOption "iotop + setcap wrapper";
+      enable = lib.mkEnableOption "iotop-c + setcap wrapper";
 
-      package = lib.mkPackageOption pkgs "iotop" { example = "iotop-c"; };
+      package = lib.mkPackageOption pkgs "iotop-c" { };
 
       enableDelayacct = lib.mkEnableOption ''
         the task_delayacct kernel task delay accounting in order to show all
