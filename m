From: "Vince v. Oosten" <vince@vince.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: add `system.copySystemConfiguration = true;`
Date: Fri, 07 Apr 2017 12:54:59 +0000
Message-ID: <24707.patch.c4526f08811a@nixpkgs.nixlore.dev>
In-Reply-To: <24707@nixpkgs.nixlore.dev>
References: <24707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24707/commits/c4526f08811a5bae0476e83ac0d8aa7a34e8fb4a
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the above line to `nixos-generate-config.pl` and explains its
effect.

This is added as an initial method for backing up `configuration.nix`
which is useful for both novice users (which do not split-up the file as
quickly) and for advanced users (before they have configured backups).

Added because of github PR #16922 and
[noobs](http://lists.science.uu.nl/pipermail/nix-dev/2017-April/023379.html)
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 29b447912e70..d7e8f67f7406 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -615,6 +615,13 @@ $bootLoaderConfig
   #   uid = 1000;
   # };
 
+  # Copies this file into the resulting profile.
+  # It can be found in every profile in /nix/var/nix/profiles/ ,
+  # and the currently used one at /run/current-system/ .
+  # Note that this only copies configuration.nix,
+  # and not any included files like hardware-configuration.nix.
+  system.copySystemConfiguration = true;
+
   # The NixOS release to be compatible with for stateful data such as databases.
   system.stateVersion = "${\(qw(@nixosRelease@))}";
 
