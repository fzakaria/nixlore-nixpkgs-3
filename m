From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! nixos/gnome3: add environment.gnome3.enableExtensions option
Date: Sun, 09 Sep 2018 16:23:21 +0000
Message-ID: <46433.patch.966f3e28a54c@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433/commits/966f3e28a54c9c1fc3fb3b648544aec013dd9f15
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to add add a lock file, to prevent users from modifying / overriding
the system (default) settings. However, it doesn't work.
---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 47882b2417be..ed2e9eef7d0e 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -329,6 +329,15 @@ in
           enabled-extensions=${extensionUuids}
         '';
 
+     # Add a lock file, it prevents users from modifying / overriding the
+     # system (default) settings.
+     # FIXME: It doesn't work! Users can still change these settings.
+     # Ref. https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/7/html/desktop_migration_and_administration_guide/custom-default-values-system-settings
+     environment.etc."dconf/db/local.d/locks/00-org-gnome-shell-enabled-extensions".text = ''
+       # Prevent this key from being overridden by users (enforcing declarative style)
+       /org/gnome/shell/enabled-extensions
+     '';
+
       # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-3-36/elements/core/meta-gnome-core-shell.bst
       environment.systemPackages = with pkgs.gnome3; [
         adwaita-icon-theme
