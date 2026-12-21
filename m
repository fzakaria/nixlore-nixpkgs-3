From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/sabnzbd: drop the obsolete html_login option
Date: Mon, 21 Dec 2026 19:37:12 +0000
Message-ID: <605668.patch.b138a943777a@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668/commits/b138a943777a6d945ae404fd1fe24f218f1fc8dd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193712.vKTKmoy9qHRhxGR0gTYIY-QhMvFuOpItXHqdrGA1mIQ@z>

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../manual/release-notes/rl-2705.section.md   |  5 +++++
 .../services/networking/sabnzbd/default.nix   | 20 +++++++++++--------
 nixos/tests/sabnzbd-module.nix                |  8 ++++----
 3 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..7801ae77082f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -33,6 +33,11 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
+- SABnzbd 5.2 removed HTTP Basic authentication for the web interface.
+  Remove `services.sabnzbd.settings.misc.html_login` from your NixOS configuration or `html_login` from your `sabnzbd.ini`.
+  If you set it to `false`, review your reverse proxy and `inet_exposure` settings before upgrading.
+  With `inet_exposure = 5`, local clients can now access the web interface without logging in even when a username and password are configured.
+
 - Dux 2.2 uses `dux-qt-runtime` instead of Quickshell.
   Remove the obsolete options `programs.dux-shell.quickshell.package`, `programs.dux-calendar.quickshell.package`, and `services.displayManager.dux-greeter.quickshell.package` from your configuration.
 
diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index 3775ba680758..a318dcff6140 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -253,14 +253,6 @@ in
                 default = "";
                 example = "500M";
               };
-              html_login = mkOption {
-                type = types.bool;
-                description = ''
-                  Prompt for login with an html login mask if enabled,
-                  otherwise prompt for basic auth (useful for SSO)
-                '';
-                default = true;
-              };
               inet_exposure = mkOption {
                 type = enumFromAttrs {
                   "none" = 0;
@@ -469,6 +461,18 @@ in
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.settings.misc ? html_login);
+        message = ''
+          SABnzbd 5.2 removed HTTP Basic authentication for the web interface.
+          Remove `services.sabnzbd.settings.misc.html_login` from your configuration.
+          If it was false, review your reverse proxy and `inet_exposure` settings.
+          With `inet_exposure = 5`, local clients can access the web interface without logging in.
+        '';
+      }
+    ];
+
     warnings = lib.optional (cfg.configFile != null) ''
       `sabnzbd.configFile` is deprecated, consider using `sabnzbd.settings` instead.
       If you have values set in `sabnzbd.settings` set, they will be ignored.
diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
index 4398c5401832..eb3dc751211e 100644
--- a/nixos/tests/sabnzbd-module.nix
+++ b/nixos/tests/sabnzbd-module.nix
@@ -21,7 +21,7 @@ let
         ];
         settings = {
           misc = {
-            html_login = false;
+            direct_decode = false;
             inet_exposure = "api (full)";
             api_key = "123456";
           };
@@ -45,7 +45,7 @@ let
           servers_url="http://127.0.0.1:8080/api?mode=get_config&section=servers&output=json&apikey=123456"
 
           [[ $(curl $misc_url | jq .config.misc.inet_exposure) == 3 ]]
-          [[ $(curl $misc_url | jq .config.misc.html_login) == "false" ]]
+          [[ $(curl $misc_url | jq .config.misc.direct_decode) == "false" ]]
 
           [[ $(curl $servers_url | jq .config.servers[0].enable) == 1 ]]
           [[ $(curl $servers_url | jq .config.servers[0].required) == 1 ]]
@@ -84,7 +84,7 @@ in
           configFile = builtins.toFile "config.ini" ''
             [misc]
             inet_exposure = 2
-            html_login = 0
+            direct_decode = 0
             api_key = abcdef
             log_dir = /var/lib/sabnzbd
             admin_dir = /var/lib/sabnzbd
@@ -99,7 +99,7 @@ in
             misc_url="http://127.0.0.1:8080/api?mode=get_config&section=misc&output=json&apikey=abcdef"
 
             [[ $(curl $misc_url | jq .config.misc.inet_exposure) == 2 ]]
-            [[ $(curl $misc_url | jq .config.misc.html_login) == "false" ]]
+            [[ $(curl $misc_url | jq .config.misc.direct_decode) == "false" ]]
           '')
         ];
       };
