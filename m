From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/55] vms module: autosetup channels
Date: Sat, 10 Feb 2018 22:15:27 +0000
Message-ID: <34823.patch.e709b8dc7e6c@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/e709b8dc7e6c211ad74e57be642b93b4ae7f6c26
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 54b3bed60351..1369c84fdaed 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -87,6 +87,21 @@ let
         description = "Number of cores available to this VM.";
       };
 
+      channels = mkOption {
+        type = with types; attrsOf str;
+        default = {};
+        example = {
+          nixos = "https://nixos.org/channels/nixos-unstable";
+        };
+        description =
+          ''
+            Channel to make available to the VM. Note that its base
+            configuration will not be built with this channel, but with the
+            channel of the enclosing configuration.nix. It will only be used for
+            things such as <command>nix-shell -p iotop</command>.
+          '';
+      };
+
       store = mkOption {
         type = types.path;
         internal = true;
@@ -192,6 +207,13 @@ let
         mount -t overlay overlay $targetRoot/nix/store \
           -o lowerdir=$targetRoot/nix/.ro-store,upperdir=$targetRoot/nix/.rw-store/store,workdir=$targetRoot/nix/.rw-store/work || fail
       '';
+    boot.postBootCommands =
+      concatMapStrings (chan:
+        ''
+          ${config.nix.package.out}/bin/nix-channel --add \
+            ${cfg.machines.${name}.channels.${chan}} ${chan}
+        ''
+      ) (attrNames cfg.machines.${name}.channels);
 
     fileSystems = {
       "/".device = "/dev/vda";
