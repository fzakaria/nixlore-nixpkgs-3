From: "SimplyMao" <maoirymden@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/niri: use oo7 as default secret service
Date: Tue, 29 Dec 2026 15:19:53 +0000
Message-ID: <608972.patch.0339d98b80a3@nixpkgs.nixlore.dev>
In-Reply-To: <608972@nixpkgs.nixlore.dev>
References: <608972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608972/commits/0339d98b80a34bf81a76afdb3d1917c87e7d8d36
X-GitHub-Login: SimplyMao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229151953.-RQ-NaDjyHAxIj80l9E6EjUItuUeGE73oJBCI3NML9o@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/programs/wayland/niri.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 4e376cce7e9a..d7c93909ed65 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -43,7 +43,16 @@ in
 
           # Recommended by upstream
           # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
-          gnome.gnome-keyring.enable = lib.mkDefault (!config.services.oo7.enable);
+          #
+          # Only one Secret Service provider should run at a time, so defer to
+          # gnome-keyring if something else enables it.
+          oo7.enable = lib.mkIf (!config.services.gnome.gnome-keyring.enable) (lib.mkDefault true);
+
+          # Otherwise only enabled by default together with gnome-keyring.
+          # Conflicts with the other SSH agents.
+          gnome.gcr-ssh-agent.enable = lib.mkIf (
+            !config.programs.ssh.startAgent && !config.services.yubikey-agent.enable
+          ) (lib.mkDefault true);
         };
 
         systemd.packages = [ cfg.package ];
