From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lxd-container.nix: init
Date: Thu, 16 May 2019 04:20:35 +0000
Message-ID: <61583.patch.405ccc17efcd@nixpkgs.nixlore.dev>
In-Reply-To: <61583@nixpkgs.nixlore.dev>
References: <61583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61583/commits/405ccc17efcd280fa7bfa9c119bdc33c7d2515c7
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #43781

Add an LXD-based container. Based on some documentation found here:

https://github.com/lxc/lxd/blob/master/doc/image-handling.md

It’s very close to the lxc container image, but with the toplevel in
rootfs/ and some meta information in metadata.yaml. I took some basic
info from the NixOS configuration for this. My main use case is
getting a Chrome OS laptop setup with Crostini.

Eventually, I want to try to get this in some image registries like
https://us.images.linuxcontainers.org/, but they don’t appear to have
any process for including new distros. I’ve opened an issue here:

https://github.com/lxc/lxc-ci/issues/38
---
 .../modules/virtualisation/lxd-container.nix  | 50 +++++++++++++++++++
 nixos/release.nix                             |  6 +++
 2 files changed, 56 insertions(+)
 create mode 100644 nixos/modules/virtualisation/lxd-container.nix

diff --git a/nixos/modules/virtualisation/lxd-container.nix b/nixos/modules/virtualisation/lxd-container.nix
new file mode 100644
index 000000000000..a98d9c487c7a
--- /dev/null
+++ b/nixos/modules/virtualisation/lxd-container.nix
@@ -0,0 +1,50 @@
+{ lib, config, pkgs, ... }:
+
+# Partially taken from ../profilers/docker-container.nix
+# TODO: Rework module hierarchy to provide a generic “open container
+# profile.
+
+let
+
+  # Can’t find official documentation for this?
+  # Found some info here:
+  # https://github.com/lxc/lxd/blob/master/doc/image-handling.md#content
+  # But no comprehensive docs. They must be somewhere!
+  metadata = {
+    architecture = pkgs.stdenv.hostPlatform.parsed.cpu.name;
+    creation_date = 0;
+    properties = rec {
+      os = "NixOS";
+      description = "${os} ${lib.trivial.codeName} ${lib.version}";
+      inherit (lib.trivial) release;
+    };
+  };
+
+  pkgs2storeContents = map (x: { object = x; symlink = "none"; });
+
+in {
+  imports = [ ./lxc-container.nix ];
+
+  system.build.tarball = pkgs.callPackage ../../lib/make-system-tarball.nix {
+    contents = [
+      {
+        source = "${config.system.build.toplevel}/.";
+        target = "./rootfs";
+      }
+    ];
+    extraArgs = "--owner=0";
+
+    # Add init script to image
+    storeContents = pkgs2storeContents [
+      config.system.build.toplevel pkgs.stdenv
+    ];
+
+    extraCommands = ''
+      # Some container managers like lxc need these
+      mkdir -p rootfs/proc rootfs/sys rootfs/dev
+
+      cp ${builtins.toFile "metadata.yaml" (lib.generators.toYAML {} metadata)} metadata.yaml
+    '';
+  };
+
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index df2c52ccd0b6..304b9a1fc8ed 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -228,6 +228,12 @@ in rec {
     inherit system;
   });
 
+  # Wrapper around container tarball based on the above.
+  lxdContainer = forAllSystems (system: makeSystemTarball {
+    module = ./modules/virtualisation/lxd-container.nix;
+    inherit system;
+  });
+
   /*
   system_tarball_fuloong2f =
     assert builtins.currentSystem == "mips64-linux";
