From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] move options.uim to options.programs.uim
Date: Wed, 30 Apr 2014 12:02:32 +0000
Message-ID: <2450.patch.7df91e64980e@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450/commits/7df91e64980e42cea906bee20be3ead2f3db2b95
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/uim.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/uim.nix b/nixos/modules/programs/uim.nix
index d4d154505717..3454dfa4e7f1 100644
--- a/nixos/modules/programs/uim.nix
+++ b/nixos/modules/programs/uim.nix
@@ -3,11 +3,11 @@
 with pkgs.lib;
 
 let
-  cfg = config.uim;
+  cfg = config.programs.uim;
 in
 {
   options = {
-    uim = {
+    programs.uim = {
       enable = mkOption {
         type = types.bool;
         default = false;
