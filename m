From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/gnome-initial-setup: add gnome-initial-setup user
Date: Fri, 30 Oct 2026 19:09:13 +0000
Message-ID: <581083.patch.0c17c86b4e7d@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/0c17c86b4e7dc34d20b77bbce05bbc2b134b343d
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since NixOS doesn't support systemd-userdbd, the gnome-initial-setup user
needs to be pre-allocated.
---
 .../services/desktops/gnome/gnome-initial-setup.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index e72574795e65..8cfcde8cd8f4 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -93,6 +93,13 @@ in
     ];
 
     users = {
+      users.gnome-initial-setup = {
+        isSystemUser = true;
+        group = "gnome-initial-setup";
+        home = "/run/gdm/home/gnome-initial-setup";
+        description = "GNOME Initial Setup user";
+      };
+
       # TODO: switch to using provided gnome-initial-setup sysusers.d
       groups.gnome-initial-setup = { };
     };
