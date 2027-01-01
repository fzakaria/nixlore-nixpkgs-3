From: "Kamalei Zestri" <38802353+KamaleiZestri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shoko: Specify service user
Date: Fri, 01 Jan 2027 23:41:24 +0000
Message-ID: <610358.patch.8a6b873a8e96@nixpkgs.nixlore.dev>
In-Reply-To: <610358@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358/commits/8a6b873a8e967302049803d9b53e36cb4b6875b0
X-GitHub-Login: KamaleiZestri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101234124.VVuKVV0d-Z8vd5maa0445UZyA_n2kEVPG89WrYx4JwU@z>

commit 03423793f3cc8d19897a35eb796b5da5f8aa96d1
Author: Kamalei Zestri <38802353+KamaleiZestri@users.noreply.github.com>
Date:   Fri Jan 1 18:01:00 2027 -0600

    leave dynamicuser

commit 1a7f6910eab2dfa4511f24ab956ab3418d81ac89
Author: Kamalei Zestri <38802353+KamaleiZestri@users.noreply.github.com>
Date:   Fri Jan 1 15:53:12 2027 -0600

    make user specified
---
 nixos/modules/services/misc/shoko.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index 9b41d45ca9c1..f32c2f248a74 100644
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
@@ -81,6 +86,7 @@ in
         Type = "simple";
 
         DynamicUser = true;
+        User = cfg.user;
         StateDirectory = "shoko";
         StateDirectoryMode = 750;
 
