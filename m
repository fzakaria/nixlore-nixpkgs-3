From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/systemd: don't install home.conf example
Date: Thu, 16 Apr 2020 11:29:44 +0000
Message-ID: <85368.patch.2f4ad71aaa57@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368/commits/2f4ad71aaa57c483c06d6534023404c8ccc4ae12
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want /srv on NixOS, and /home is already created by
users-groups.nix.

Furthermore, systemd tmpfiles are set up post-activation, and so
there's absolutely no way for a user to override them.  They can't
even set their own rules in systemd.tmpfiles, because "home.conf"
comes before "nixos.conf" lexicographically, and so systemd always
picks the "home.conf" ones.
---
 nixos/modules/system/boot/systemd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 7f207e6c7ef4..891822af0b15 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -894,7 +894,10 @@ in
       "sysctl.d/50-coredump.conf".source = "${systemd}/example/sysctl.d/50-coredump.conf";
       "sysctl.d/50-default.conf".source = "${systemd}/example/sysctl.d/50-default.conf";
 
-      "tmpfiles.d/home.conf".source = "${systemd}/example/tmpfiles.d/home.conf";
+      # home.conf creates /srv (which we don't want), and /home, which
+      # is handled by NixOS anyway.
+      # "tmpfiles.d/home.conf".source = "${systemd}/example/tmpfiles.d/home.conf";
+
       "tmpfiles.d/journal-nocow.conf".source = "${systemd}/example/tmpfiles.d/journal-nocow.conf";
       "tmpfiles.d/portables.conf".source = "${systemd}/example/tmpfiles.d/portables.conf";
       "tmpfiles.d/static-nodes-permissions.conf".source = "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf";
