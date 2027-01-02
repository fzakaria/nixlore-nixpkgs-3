From: "isaac" <coding@askyourself.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oauth2-proxy: escape command-line arguments
Date: Sat, 02 Jan 2027 16:02:08 +0000
Message-ID: <610667.patch.6aa1303af94f@nixpkgs.nixlore.dev>
In-Reply-To: <610667@nixpkgs.nixlore.dev>
References: <610667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610667/commits/6aa1303af94f837569d78f4938bb4a2d0212443d
X-GitHub-Login: isaacthekind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6, claude-opus-5-6)
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  4 ++++
 nixos/modules/services/security/oauth2-proxy.nix  | 15 ++++++++++-----
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 14bb6a22e7be..f99dbb218d6a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -91,6 +91,10 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- `services.oauth2-proxy` now escapes the values it puts on the command line, so `oauth2-proxy` receives each one as written. Before, systemd expanded `${VAR}` references, `%` specifiers, and backslash escapes in them.
+  Remove any escaping you added yourself, such as `$$`, `%%`, or a doubled backslash.
+  If a value took a variable from [](#opt-services.oauth2-proxy.keyFile), put the whole setting in that file as its `OAUTH2_PROXY_*` environment variable, and leave the option unset.
+
 - `hardware.keyboard.qmk.enable` no longer gives users access to every raw HID device, because some of these devices carry key presses.
   Only QMK-specific interfaces stay accessible.
   If another configuration tool stops working with your device, add a rule for the device's configuration interface through [](#opt-services.udev.packages).
diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
index d0a5051c7b76..f961e121571b 100644
--- a/nixos/modules/services/security/oauth2-proxy.nix
+++ b/nixos/modules/services/security/oauth2-proxy.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -39,6 +40,10 @@ let
 
   getProviderOptions = cfg: provider: providerSpecificOptions.${provider} or (_: { }) cfg;
 
+  # A path below the unit's credentials directory. systemd has to expand its `%d`, so it is the one
+  # value that must not be escaped.
+  credential = name: lib.setType "credential" { inherit name; };
+
   allConfig =
     with cfg;
     {
@@ -46,7 +51,7 @@ let
       approval-prompt = approvalPrompt;
       basic-auth-password = basicAuthPassword;
       client-id = clientID;
-      client-secret-file = if clientSecretFile != null then "%d/client-secret" else null;
+      client-secret-file = if clientSecretFile != null then credential "client-secret" else null;
       custom-templates-dir = customTemplatesDir;
       email-domain = email.domains;
       http-address = httpAddress;
@@ -74,7 +79,7 @@ let
           name
           refresh
           ;
-        secret-file = if cookie.secretFile != null then "%d/cookie-secret" else null;
+        secret-file = if cookie.secretFile != null then credential "cookie-secret" else null;
         httponly = cookie.httpOnly;
       };
       set-xauthrequest = setXauthrequest;
@@ -101,16 +106,16 @@ let
     lib.optionalString (attr != null && attr != [ ]) (
       if lib.isDerivation attr then
         mapConfig key (toString attr)
+      else if lib.isType "credential" attr then
+        "--${key}=%d/${attr.name}"
       else if (builtins.typeOf attr) == "set" then
         lib.concatStringsSep " " (lib.mapAttrsToList (name: value: mapConfig (key + "-" + name) value) attr)
       else if (builtins.typeOf attr) == "list" then
         lib.concatMapStringsSep " " (mapConfig key) attr
       else if (builtins.typeOf attr) == "bool" then
         "--${key}=${lib.boolToString attr}"
-      else if (builtins.typeOf attr) == "string" then
-        "--${key}='${attr}'"
       else
-        "--${key}=${toString attr}"
+        utils.escapeSystemdExecArg "--${key}=${toString attr}"
     );
 
   configString = lib.concatStringsSep " " (lib.mapAttrsToList mapConfig allConfig);
