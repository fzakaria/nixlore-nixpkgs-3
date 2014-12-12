From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos: container profile, fix a few things
Date: Fri, 12 Dec 2014 13:16:04 +0000
Message-ID: <5309.patch.2350bcc60f67@nixpkgs.nixlore.dev>
In-Reply-To: <5309@nixpkgs.nixlore.dev>
References: <5309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5309/commits/2350bcc60f67ed4e159960c531b4d13915e8e0a3
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/container.nix | 4 +---
 nixos/release.nix                    | 2 +-
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/profiles/container.nix b/nixos/modules/profiles/container.nix
index e6344a0d5c7a..dd2e6579a932 100644
--- a/nixos/modules/profiles/container.nix
+++ b/nixos/modules/profiles/container.nix
@@ -41,9 +41,7 @@ in {
         rm /nix-path-registration
       fi
 
-      # nixos-rebuild also requires a "system" profile and an
-      # /etc/NIXOS tag.
-      touch /etc/NIXOS
+      # nixos-rebuild also requires a "system" profile
       ${config.nix.package}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
     '';
 
diff --git a/nixos/release.nix b/nixos/release.nix
index ed8781363986..9d5bc9ad31f9 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -214,7 +214,7 @@ in rec {
   });
 
   # Provide container tarball for lxc, libvirt-lxc, docker-lxc, ...
-  container_tarball = forAllSystems (system: makeSystemTarball {
+  containerTarball = forAllSystems (system: makeSystemTarball {
     module = ./modules/virtualisation/lxc-container.nix;
     inherit system;
   });
