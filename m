From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/schleuder: adapt to schleuder 5.0
Date: Wed, 03 Jun 2026 06:03:51 +0000
Message-ID: <527421.patch.4fc0455d4fa4@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/4fc0455d4fa4f29e1dd83d25d231306705c65579
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060351.1dksvo-_KTriEaQIPIIp0bbpktAbMN92oQzm8JttScc@z>

- replace the keyserver setting, which Schleuder 5.0 no longer reads,
  with vks_keyserver and sks_keyserver, and warn if it is still set
- make schleuder-weekly-key-maintenance a oneshot service; systemd
  refused to load it because it has two ExecStart= lines
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/services/mail/schleuder.nix     | 23 +++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index bbdea59bc687..247f15b650d0 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -28,6 +28,8 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- `schleuder` has been updated to 5.0. The `services.schleuder.settings.keyserver` setting is no longer read; use [](#opt-services.schleuder.settings.vks_keyserver) and [](#opt-services.schleuder.settings.sks_keyserver) instead, which must include the protocol scheme (e.g. `https://`). Upstream also changed the default umask to `0077` and now fetches keys itself instead of using `dirmngr`. See the [upstream changelog](https://0xacab.org/schleuder/schleuder/blob/main/CHANGELOG.md).
+
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
index 0697eb4407d1..25361c77661e 100644
--- a/nixos/modules/services/mail/schleuder.nix
+++ b/nixos/modules/services/mail/schleuder.nix
@@ -61,14 +61,24 @@ in
       '';
       type = lib.types.submodule {
         freeformType = settingsFormat.type;
-        options.keyserver = lib.mkOption {
+        options.vks_keyserver = lib.mkOption {
           type = lib.types.str;
           description = ''
-            Key server from which to fetch and update keys.
+            Verifying key server (VKS API) from which to fetch keys.
+            Must include the protocol scheme. Set to an empty string to disable.
+          '';
+          default = "https://keys.openpgp.org";
+        };
+        options.sks_keyserver = lib.mkOption {
+          type = lib.types.str;
+          description = ''
+            Traditional key server (SKS API), queried only if the VKS key server has no key.
+            Must include the protocol scheme. Set to an empty string to disable.
 
-            Note that NixOS uses a different default from upstream, since the upstream default sks-keyservers.net is deprecated.
+            Note that NixOS uses a different default from upstream, since the upstream default sks-keyservers.net is defunct.
           '';
-          default = "keys.openpgp.org";
+          default = "";
+          example = "https://keyserver.ubuntu.com";
         };
       };
       default = { };
@@ -89,6 +99,10 @@ in
     };
   };
   config = lib.mkIf cfg.enable {
+    warnings = lib.optional (cfg.settings ? keyserver) ''
+      services.schleuder.settings.keyserver is ignored since Schleuder 5.0.
+      Use services.schleuder.settings.vks_keyserver and services.schleuder.settings.sks_keyserver instead.
+    '';
     assertions = [
       {
         assertion = !(cfg.settings.api ? valid_api_keys);
@@ -164,6 +178,7 @@ in
               "${pkgs.schleuder}/bin/schleuder refresh_keys"
               "${pkgs.schleuder}/bin/schleuder check_keys"
             ];
+            Type = "oneshot";
           };
         };
       };
