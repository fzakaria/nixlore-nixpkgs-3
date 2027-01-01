From: "Kamalei Zestri" <38802353+KamaleiZestri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] make user specified
Date: Fri, 01 Jan 2027 23:41:24 +0000
Message-ID: <610358.patch.1a7f6910eab2@nixpkgs.nixlore.dev>
In-Reply-To: <610358@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358/commits/1a7f6910eab2dfa4511f24ab956ab3418d81ac89
X-GitHub-Login: KamaleiZestri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101234124.TalCdDYc8ow08HoopjQxJvIxIlk4lyyLnDJKZbhQFFk@z>

---
 nixos/modules/services/misc/shoko.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index 9b41d45ca9c1..8e37c4131461 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -30,6 +30,11 @@ in
       enable = mkEnableOption "Shoko";
 
       package = mkPackageOption pkgs "shoko" { };
+      user = mkOption {
+        type = types.str;
+        default = "shoko";
+        description = "User account under which Shoko runs.";
+      };
       webui = mkPackageOption pkgs "shoko-webui" { nullable = true; };
       plugins = mkOption {
         type = types.listOf types.package;
@@ -80,7 +85,7 @@ in
       serviceConfig = {
         Type = "simple";
 
-        DynamicUser = true;
+        User = cfg.user;
         StateDirectory = "shoko";
         StateDirectoryMode = 750;
 
