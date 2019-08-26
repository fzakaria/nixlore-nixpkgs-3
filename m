From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Mon, 26 Aug 2019 03:45:37 +0000
Message-ID: <67475.patch.28b5baf127b6@nixpkgs.nixlore.dev>
In-Reply-To: <67475@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475/commits/28b5baf127b6d79ff53f73e5e02652046df7ede8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be useful for the many people who accidentally delete their
configuration.nix file.

The alternative of changing the default of this option to true won't
work well because for some NixOS build, we can't assume for the
configuration file to be at the standard location. E.g. in nixops,
<nixos-config> will point to something completely different than what
the nixops evaluation thinks, therefore leaking the nixops deploy users
config into the deployment machines.
---
 nixos/modules/installer/tools/tools.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 05add59117d1..bd2f8badc0ce 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -157,6 +157,12 @@ in
         #   extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
         # };
 
+        # With this option enabled, if you accidentally remove this file you can
+        # still recover it from
+        # - /run/current-system/configuration.nix (last one)
+        # - /nix/var/nix/profiles/system-*/configuration.nix (old versions)
+        system.copySystemConfiguration = true;
+
         # This value determines the NixOS release with which your system is to be
         # compatible, in order to avoid breaking some software such as database
         # servers. You should change this only after NixOS release notes say you
