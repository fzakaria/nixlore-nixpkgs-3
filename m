From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/88] nixos/storage: Provide system.build.nixpart-spec
Date: Sun, 25 Dec 2016 06:10:50 +0000
Message-ID: <21403.patch.dbfb050cbd0c@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/dbfb050cbd0c8c7efba73c2572b80a4b42241b09
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to make it easier to evaluate the config with only the storage
options returned as JSON, along with all the stuff already built like
for example match.script options for disks.

If we'd only nix-instantiate the config we'd only get the .drv for the
script which we'd need to realize in another step.

In addition to that, it also makes it easier to do more extensive
validation on the storage options and we also have a way to even return
an entirely different JSON structure to what we have set in the options,
even though we don't intend to do that.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 8312cfd1834a..304ecd45bd62 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -222,4 +222,10 @@ in
             + " \"btrfs\" is expected because `fileSystems.${fs}.storage'"
             + " is set to `${cfg.storage}'.";
   }) config.fileSystems;
+
+  config.system.build.nixpart-spec = let
+    json = builtins.toJSON {
+      inherit (config) fileSystems swapDevices storage;
+    };
+  in pkgs.writeText "nixpart.json" json;
 }
