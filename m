From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/release: add GNOME3 ISO
Date: Thu, 08 Aug 2019 04:25:05 +0000
Message-ID: <66313.patch.6c5dd0bbe17a@nixpkgs.nixlore.dev>
In-Reply-To: <66313@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313/commits/6c5dd0bbe17a946426ee61e0d77969b4168e6269
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note we're not using wayland default in the graphical media because it
could cause headaches for Nvidia users. But the session is still available.
---
 nixos/doc/manual/installation/installing.xml      |  2 +-
 nixos/doc/manual/release-notes/rl-1909.xml        |  5 +++++
 .../cd-dvd/installation-cd-graphical-gnome.nix    | 15 +++++++++++----
 nixos/release-combined.nix                        |  1 +
 nixos/release.nix                                 |  6 ++++++
 5 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 63dc036747c9..db494727ae56 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -36,7 +36,7 @@
 
   <para>
    If you downloaded the graphical ISO image, you can run <command>systemctl
-   start display-manager</command> to start KDE. If you want to continue on the
+   start display-manager</command> to start the DE. If you want to continue on the
    terminal, you can use <command>loadkeys</command> to switch to your
    preferred keyboard layout. (We even provide neo2 via <command>loadkeys de
    neo</command>!)
diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index e177f88cb914..ad7edd761612 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -39,6 +39,11 @@
      To gain root privileges in the graphical session use <literal>sudo</literal> without a password.
     </para>
   </listitem>
+  <listitem>
+    <para>
+      We now distribute a GNOME3 graphical ISO.
+    </para>
+  </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
index 0b813bbf37b4..1a44a27f3528 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
@@ -10,12 +10,19 @@ with lib;
 
   services.xserver.desktopManager.gnome3.enable = true;
 
-  services.xserver.displayManager.slim.enable = mkForce false;
+  services.xserver.displayManager.slim.enable = lib.mkForce false;
 
-  # Auto-login as root.
-  services.xserver.displayManager.gdm.autoLogin = {
+  # wayland can be problematic for some hardware
+  services.xserver.desktopManager.default = "gnome-xorg";
+
+  services.xserver.displayManager.gdm = {
     enable = true;
-    user = "root";
+    # This might be problematic on a live system
+    autoSuspend = false;
+    autoLogin = {
+      enable = true;
+      user = "live";
+    };
   };
 
 }
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index b9a9515f94ef..15166203a704 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -55,6 +55,7 @@ in rec {
         (all nixos.manual)
 
         nixos.iso_graphical.x86_64-linux or []
+        nixos.iso_graphical_gnome3.x86_64-linux or []
         nixos.iso_minimal.aarch64-linux or []
         nixos.iso_minimal.i686-linux or []
         nixos.iso_minimal.x86_64-linux or []
diff --git a/nixos/release.nix b/nixos/release.nix
index df2c52ccd0b6..b958a5a52bb9 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -155,6 +155,12 @@ in rec {
     inherit system;
   });
 
+  iso_graphical_gnome3 = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {
+    module = ./modules/installer/cd-dvd/installation-cd-graphical-gnome.nix;
+    type = "graphical-gnome3";
+    inherit system;
+  });
+
   # A variant with a more recent (but possibly less stable) kernel
   # that might support more hardware.
   iso_minimal_new_kernel = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system: makeIso {
