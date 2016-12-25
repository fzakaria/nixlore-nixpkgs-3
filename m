From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/88] nixos/storage: Don't put whole config in devspec
Date: Sun, 25 Dec 2016 06:11:08 +0000
Message-ID: <21403.patch.c97a18a64a19@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/c97a18a64a193167adb1021005b61fb02fa282d5
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it may be handy to put the whole configuration of the
corresponding device specification into the values of the options
referring to them, this unfortunately blows up the size of the JSON
output we pass to nixpart.

This is unnecessary because we're only interested in the UUID.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 4 ++--
 nixos/modules/tasks/storage/lib.nix     | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index d9854b0e1529..b9a3c856569c 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -281,7 +281,7 @@ in
         # If no label is set, reference the device via the generated UUID in
         # genericOptions.uuid.
         (lib.mkIf (config.storage != null && config.label == null) {
-          device = "/dev/disk/by-uuid/${config.storage.config.uuid}";
+          device = "/dev/disk/by-uuid/${config.storage.uuid}";
         })
       ];
     }));
@@ -304,7 +304,7 @@ in
       # If no label is set, reference the device via the generated UUID in
       # genericOptions.uuid.
       config = lib.mkIf (config.storage != null && !options.label.isDefined) {
-        device = "/dev/disk/by-uuid/${config.storage.config.uuid}";
+        device = "/dev/disk/by-uuid/${config.storage.uuid}";
       };
     }));
   };
diff --git a/nixos/modules/tasks/storage/lib.nix b/nixos/modules/tasks/storage/lib.nix
index c39b3ffb1a18..ab194759e091 100644
--- a/nixos/modules/tasks/storage/lib.nix
+++ b/nixos/modules/tasks/storage/lib.nix
@@ -92,10 +92,10 @@ let
   in if typeAndName == null then null else rec {
     type = lib.head typeAndName;
     name = lib.last typeAndName;
-    # The configuration entry for the storage spec. Note that we don't need to
-    # check whether ${type} and ${name} exist, because they're already checked
-    # in assertSpec.
-    config = cfg.${type}.${name};
+    # The generated UUID for the storage spec. Note that we don't need to check
+    # whether ${type} and ${name} exist, because they're already checked in
+    # assertSpec.
+    inherit (cfg.${type}.${name}) uuid;
   };
 
   /* Validate the device specification and return true if it's valid or false if
