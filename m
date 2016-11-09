From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos: update xserver documentation and usages
Date: Wed, 09 Nov 2016 02:54:50 +0000
Message-ID: <20271.patch.21d1dc7c5d70@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/21d1dc7c5d7042b0af7c2157e4f8a0caccbe3b02
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/modularity.xml |  5 +-
 nixos/doc/manual/configuration/x-windows.xml  | 14 +++++-
 nixos/doc/manual/release-notes/rl-1709.xml    | 50 +++++++++++++++++++
 .../installer/tools/nixos-generate-config.pl  |  1 -
 .../services/x11/desktop-managers/default.nix |  2 +
 .../services/x11/window-managers/default.nix  |  2 +-
 nixos/release.nix                             |  4 +-
 nixos/tests/common/x11.nix                    |  4 +-
 nixos/tests/gnome3-gdm.nix                    |  2 -
 nixos/tests/gnome3.nix                        |  2 -
 nixos/tests/i3wm.nix                          |  3 +-
 nixos/tests/lightdm.nix                       |  3 +-
 nixos/tests/plasma5.nix                       |  1 -
 nixos/tests/sddm.nix                          |  8 +--
 nixos/tests/slim.nix                          |  1 -
 nixos/tests/xfce.nix                          |  3 --
 16 files changed, 75 insertions(+), 30 deletions(-)

diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
index 437b0a698fa0..88d59899d061 100644
--- a/nixos/doc/manual/configuration/modularity.xml
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -35,9 +35,8 @@ latter might look like this:
 <programlisting>
 { config, pkgs, ... }:
 
-{ services.xserver.enable = true;
-  services.xserver.displayManager.select = "sddm";
-  services.xserver.desktopManager.select = "plasma5";
+{ 
+  services.xserver.desktopManager.select = [ "plasma5" ];
 }
 </programlisting>
 
diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index e8d21e2cb077..bdcf5ce75f98 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -35,10 +35,20 @@ services.xserver.windowManager.select = [ "i3" ];
 </programlisting>
 </para>
 
+<note><para>It is possible to use more than one window manager or desktop
+manager at the same time by adding items to the list. In this case, the
+first item of the list will become the default window manager or desktop
+manager.
+<programlisting>
+services.xserver.desktopManager.select = [ "plasma5" "xfce" ];
+services.xserver.windowManager.select = [ "xmonad" "i3" ];
+</programlisting>
+</para></note>
+
 <para>NixOS’s default <emphasis>display manager</emphasis> (the
 program that provides a graphical login prompt and manages the X
-server) is SLiM. You can select an alternative one by picking one
-of the following lines:
+server) depends on the selected desktop manager or window manager. 
+You can select an alternative one by picking one of the following lines:
 <programlisting>
 services.xserver.displayManager.select = "sddm";
 services.xserver.displayManager.select = "lightdm";
diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
index 6948c22cc88f..6cb302b085ef 100644
--- a/nixos/doc/manual/release-notes/rl-1709.xml
+++ b/nixos/doc/manual/release-notes/rl-1709.xml
@@ -89,6 +89,56 @@ rmdir /var/lib/ipfs/.ipfs
       The <literal>postgres</literal> default <literal>dataDir</literal> has changed from <literal>/var/db/postgres</literal> to <literal>/var/lib/postgresql/$psqlSchema</literal> where $psqlSchema is 9.6 for example.
     </para>
   </listitem>
+  <listitem>
+    <para>
+      The X server configuration interface changed, especially <literal>services.xserver.displayManager.*.enable</literal>,
+      <literal>services.xserver.windowManager.*.enable</literal> and <literal>services.xserver.desktopManager.*.enable</literal> options.
+      The <literal>services.xserver.desktopManager.default</literal> and <literal>services.xserver.windowManager.default</literal> have also
+      been removed.
+    </para>
+    <para>
+      <literal>services.xserver.displayManager.*.enable</literal> option was moved to <literal>services.xserver.displayManager.select</literal>
+      that has the <literal>nullOr enum</literal> type. The value of <literal>services.xserver.displayManager.select</literal> should be the name
+      of the used display manager. For example a configuration that was using:
+<programlisting>
+services.xserver.displayManager.lightdm.enable = true;
+</programlisting>
+      Should be changed to:
+<programlisting>
+services.xserver.displayManager.select = "lightdm";
+</programlisting>
+      Note: In case a desktop manager or a window manager is enabled, setting <literal>services.xserver.displayManager.select</literal> 
+      is optional. If it is not explicitely set, its value will be set accordingly to the default window or desktop manager.
+    </para>
+    <para>
+      <literal>services.xserver.windowManager.*.enable</literal> option was moved to <literal>services.xserver.windowManager.select</literal>
+      that has the <literal>listOf enum</literal> type. The value of <literal>services.xserver.displayManager.select</literal> should be set to a
+      list of the used window managers names. For example a configuration that was using:
+<programlisting>
+services.xserver.windowManager.i3.enable = true;
+</programlisting>
+      Should be changed to:
+<programlisting>
+services.xserver.windowManager.select = [ "i3" ];
+</programlisting>
+      Note: This option is a list because it is possible to enable multiple window managers at the same time.
+      If multiple window managers are set, the first in the list will become the default one.
+    </para>
+    <para>
+      <literal>services.xserver.desktopManager.*.enable</literal> option was moved to <literal>services.xserver.desktopManager.select</literal>
+      that has the <literal>listOf enum</literal> type. The value of <literal>services.xserver.desktopManager.select</literal> should be set to a
+      list of the used desktop managers names. For example a configuration that was using:
+<programlisting>
+services.xserver.desktopManager.plasma5.enable = true;
+</programlisting>
+      Should be changed to:
+<programlisting>
+services.xserver.desktopManager.select = [ "plasma5" ];
+</programlisting>
+      Note: This option is a list because it is possible to enable multiple desktop managers at the same time.
+      If multiple desktop managers are set, the first in the list will become the default one.
+    </para>
+  </listitem>
 </itemizedlist>
 
 
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index f28efd0b537d..560f34d7d847 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -606,7 +606,6 @@ $bootLoaderConfig
   # services.xserver.xkbOptions = "eurosign:e";
 
   # Enable the KDE Desktop Environment.
-  # services.xserver.displayManager.select = "sddm";
   # services.xserver.desktopManager.select = [ "plasma5" ];
 
   # Define a user account. Don't forget to set a password with ‘passwd’.
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index ca013f4ceb89..bddba769d6a2 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -24,6 +24,8 @@ in
         default = [];
         description = ''
           Select which desktop manager to use.
+          Selecting a desktop manager will automatically enable the X server and a default display manager.
+          The First item in the list will be made the default window manager.
         '';
       };
 
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 0255bf69bbda..a86c31a4dee0 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -17,7 +17,7 @@ in
         default = [];
         description = ''
           Select which window manager to use.
-          Selecting a window manager will automatically enable the X server.
+          Selecting a window manager will automatically enable the X server and a default display manager.
           The First item in the list will be made the default window manager.
         '';
       };
diff --git a/nixos/release.nix b/nixos/release.nix
index ab9010d2e695..ef2c58238cdc 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -330,13 +330,13 @@ in rec {
       });
 
     kde = makeClosure ({ pkgs, ... }:
-      { services.xserver.enable = true;
+      { 
         services.xserver.displayManager.select = "sddm";
         services.xserver.desktopManager.select = [ "plasma5" ];
       });
 
     xfce = makeClosure ({ pkgs, ... }:
-      { services.xserver.enable = true;
+      {
         services.xserver.desktopManager.select = [ "xfce" ];
       });
 
diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index bb0b91e25489..c607eb9d1161 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -1,9 +1,7 @@
-{ services.xserver.enable = true;
-
+{ 
   # Automatically log in.
   services.xserver.displayManager.select = "auto";
 
   # Use IceWM as the window manager.
   services.xserver.windowManager.select = [ "icewm" ];
-
 }
diff --git a/nixos/tests/gnome3-gdm.nix b/nixos/tests/gnome3-gdm.nix
index dde177d2714b..6f2011f7547e 100644
--- a/nixos/tests/gnome3-gdm.nix
+++ b/nixos/tests/gnome3-gdm.nix
@@ -9,8 +9,6 @@ import ./make-test.nix ({ pkgs, ...} : {
 
     { imports = [ ./common/user-account.nix ];
 
-      services.xserver.enable = true;
-
       services.xserver.displayManager.select = "gdm";
       services.xserver.displayManager.gdm = {
         autoLogin = {
diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
index 8d99247dce5e..789809f5e6bf 100644
--- a/nixos/tests/gnome3.nix
+++ b/nixos/tests/gnome3.nix
@@ -9,8 +9,6 @@ import ./make-test.nix ({ pkgs, ...} : {
 
     { imports = [ ./common/user-account.nix ];
 
-      services.xserver.enable = true;
-
       services.xserver.displayManager.select = "auto";
       services.xserver.displayManager.auto.user = "alice";
       services.xserver.desktopManager.select = [ "gnome3" ];
diff --git a/nixos/tests/i3wm.nix b/nixos/tests/i3wm.nix
index 6e93a7e65ee3..ba06b607f751 100644
--- a/nixos/tests/i3wm.nix
+++ b/nixos/tests/i3wm.nix
@@ -5,7 +5,8 @@ import ./make-test.nix ({ pkgs, ...} : {
   };
 
   machine = { lib, pkgs, ... }: {
-    imports = [ ./common/x11.nix ./common/user-account.nix ];
+    imports = [ ./common/user-account.nix ];
+    services.xserver.displayManager.select = "auto";
     services.xserver.displayManager.auto.user = "alice";
     services.xserver.windowManager.select = [ "i3" ];
   };
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
index 37583178ffa9..cd8647d62a8b 100644
--- a/nixos/tests/lightdm.nix
+++ b/nixos/tests/lightdm.nix
@@ -6,9 +6,8 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   machine = { lib, ... }: {
     imports = [ ./common/user-account.nix ];
-    services.xserver.enable = true;
     services.xserver.displayManager.select = "lightdm";
-    services.xserver.windowManager.select = [ "icewm " ];
+    services.xserver.windowManager.select = [ "icewm" ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
index 85691b97130f..704fdc53ba4a 100644
--- a/nixos/tests/plasma5.nix
+++ b/nixos/tests/plasma5.nix
@@ -8,7 +8,6 @@ import ./make-test.nix ({ pkgs, ...} :
 
   machine = { lib, ... }: {
     imports = [ ./common/user-account.nix ];
-    services.xserver.enable = true;
     services.xserver.displayManager.select = "sddm";
     services.xserver.desktopManager.select = [ "plasma5" ];
     virtualisation.memorySize = 1024;
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index e7a266a96f16..522e060cb8a1 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -11,9 +11,8 @@ let
 
       machine = { lib, ... }: {
         imports = [ ./common/user-account.nix ];
-        services.xserver.enable = true;
         services.xserver.displayManager.select = "sddm";
-        services.xserver.windowManager.select = [ "icewm " ];
+        services.xserver.windowManager.select = [ "icewm" ];
       };
 
       enableOCR = true;
@@ -39,17 +38,14 @@ let
 
       machine = { lib, ... }: {
         imports = [ ./common/user-account.nix ];
-        services.xserver.enable = true;
         services.xserver.displayManager.select = "sddm";
+        services.xserver.windowManager.select = [ "icewm" ];
         services.xserver.displayManager.sddm = {
           autoLogin = {
             enable = true;
             user = "alice";
           };
         };
-        services.xserver.windowManager.default = "icewm";
-        services.xserver.windowManager.icewm.enable = true;
-        services.xserver.desktopManager.default = "none";
       };
 
       testScript = { nodes, ... }: ''
diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
index 3dc77fe8c48f..4d560549b9fe 100644
--- a/nixos/tests/slim.nix
+++ b/nixos/tests/slim.nix
@@ -7,7 +7,6 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   machine = { pkgs, lib, ... }: {
     imports = [ ./common/user-account.nix ];
-    services.xserver.enable = true;
     services.xserver.windowManager.select = [ "icewm" ];
     services.xserver.displayManager.select = "slim";
     services.xserver.displayManager.slim = {
diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index 162d99bb4d3c..88f0f5cea990 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -9,11 +9,8 @@ import ./make-test.nix ({ pkgs, ...} : {
 
     { imports = [ ./common/user-account.nix ];
 
-      services.xserver.enable = true;
-
       services.xserver.displayManager.select = "auto";
       services.xserver.displayManager.auto.user = "alice";
-
       services.xserver.desktopManager.select = [ "xfce" ];
 
       environment.systemPackages = [ pkgs.xorg.xmessage ];
