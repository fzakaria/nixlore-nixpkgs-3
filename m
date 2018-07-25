From: "Isaac Shapira" <fresheyeball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add home option
Date: Wed, 25 Jul 2018 18:32:28 +0000
Message-ID: <44103.patch.6dcf5f74d911@nixpkgs.nixlore.dev>
In-Reply-To: <44103@nixpkgs.nixlore.dev>
References: <44103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44103/commits/6dcf5f74d911a485b3faf0740b0afadde0556ab0
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/hoogle.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index 90aa04d2762e..c7a77a41d6c6 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -43,6 +43,14 @@ in {
       defaultText = "pkgs.haskellPackages";
     };
 
+    home = mkOption {
+      type = types.string;
+      description = "Url for hoogle logo";
+      default = "https://hoogle.haskell.org";
+      defaultText = "https://hoogle.haskell.org";
+
+    };
+
   };
 
   config = mkIf cfg.enable {
@@ -53,7 +61,7 @@ in {
 
       serviceConfig = {
         Restart = "always";
-        ExecStart = ''${hoogleEnv}/bin/hoogle server --local -p ${toString cfg.port}'';
+        ExecStart = ''${hoogleEnv}/bin/hoogle server --local --port ${toString cfg.port} --home ${cfg.home}'';
 
         User = "nobody";
         Group = "nogroup";
