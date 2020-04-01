From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/local: deprecate provider
Date: Wed, 01 Apr 2020 18:55:50 +0000
Message-ID: <84019.patch.2f8162d0fee3@nixpkgs.nixlore.dev>
In-Reply-To: <84019@nixpkgs.nixlore.dev>
References: <84019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84019/commits/2f8162d0fee3b08fa98d00b41f3458765d4a4f8c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/locale.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
index 6f0565881877..1ca36a1050ec 100644
--- a/nixos/modules/config/locale.nix
+++ b/nixos/modules/config/locale.nix
@@ -64,6 +64,8 @@ in
         type = types.enum [ "manual" "geoclue2" ];
         default = "manual";
         description = ''
+          DEPRECATED: please set `services.geoclue2.enable = true;`
+
           The location provider to use for determining your location. If set to
           <literal>manual</literal> you must also provide latitude/longitude.
         '';
@@ -76,7 +78,11 @@ in
 
     environment.sessionVariables.TZDIR = "/etc/zoneinfo";
 
-    services.geoclue2.enable = mkIf (lcfg.provider == "geoclue2") true;
+    services.geoclue2.enable = mkIf (lcfg.provider == "geoclue2") (
+      lib.warn ''
+        Setting 'location.provider = "geoclue2";' is deprecated.
+        Please use 'services.geoclue2.enable = true;'
+      '' true);
 
     # This way services are restarted when tzdata changes.
     systemd.globalEnvironment.TZDIR = tzdir;
