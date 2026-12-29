From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/installer: stop creating /etc/NIXOS in images
Date: Tue, 29 Dec 2026 11:17:56 +0000
Message-ID: <608883.patch.33315c2bd6d2@nixpkgs.nixlore.dev>
In-Reply-To: <608883@nixpkgs.nixlore.dev>
References: <608883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608883/commits/33315c2bd6d2a0d9fd6fe06ff8df9f0152934350
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With an immutable /etc, this makes register-nix-paths.service fail.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 3 +--
 nixos/modules/installer/netboot/netboot.nix  | 3 +--
 nixos/modules/installer/sd-card/sd-image.nix | 3 +--
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index ff3277de9409..278113f8ba09 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -1026,8 +1026,7 @@ in
         # CD in the Nix database in the tmpfs.
         ${lib.getExe' config.nix.package.out "nix-store"} --load-db < /nix/store/nix-path-registration
 
-        # nixos-rebuild also requires a "system" profile and an /etc/NIXOS tag.
-        touch /etc/NIXOS
+        # nixos-rebuild also requires a "system" profile
         ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system
       '';
     };
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index e2e0fd78d177..ca85122ce02f 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -190,8 +190,7 @@ with lib;
         # in the Nix database in the tmpfs.
         ${lib.getExe' config.nix.package "nix-store"} --load-db < /nix/store/nix-path-registration
 
-        # nixos-rebuild also requires a "system" profile and an /etc/NIXOS tag.
-        touch /etc/NIXOS
+        # nixos-rebuild also requires a "system" profile
         ${lib.getExe' config.nix.package "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system
       '';
     };
diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 13cf0d9424c8..d965d761ffc2 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -438,8 +438,7 @@ in
         script = ''
           ${lib.getExe' config.nix.package.out "nix-store"} --load-db < ${nixPathRegistrationFile}
 
-          # nixos-rebuild also requires a "system" profile and an /etc/NIXOS tag.
-          touch /etc/NIXOS
+          # nixos-rebuild also requires a "system" profile
           ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system
 
           # Prevents this from running on later boots.
