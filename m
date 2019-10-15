From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] networkmanager: use modify_system=true
Date: Tue, 15 Oct 2019 21:36:59 +0000
Message-ID: <71208.patch.b7095ee26add@nixpkgs.nixlore.dev>
In-Reply-To: <71208@nixpkgs.nixlore.dev>
References: <71208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71208/commits/b7095ee26add8bb4142371f470af22c246d9108a
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does the following:
Allow users to modify system connections [0].

Techinically what it does is change the NM_MODIFY_SYSTEM_POLICY
to "yes" instead of "auth_admin_keep" which would require a password prompt.
That is inacted in the following polkit policy [1].

This allows us to drop a permissive looking polkit rule, and we don't
have to instruct users to add themselves to the "networkmanager" group.

All relevant documentation is updated.

[0]: https://gitlab.freedesktop.org/NetworkManager/NetworkManager/blob/1.20.4/meson_options.txt#L17
[1]: https://gitlab.freedesktop.org/NetworkManager/NetworkManager/blob/1.20.4/data/org.freedesktop.NetworkManager.policy.in.in#L115
---
 .../manual/configuration/network-manager.xml  |  8 ------
 nixos/doc/manual/configuration/user-mgmt.xml  |  4 +--
 nixos/doc/manual/configuration/wireless.xml   |  5 ++--
 .../modules/profiles/installation-device.nix  |  2 +-
 .../services/networking/networkmanager.nix    | 28 -------------------
 .../networking/network-manager/default.nix    |  2 ++
 6 files changed, 7 insertions(+), 42 deletions(-)

diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
index d103ee249783..6819b7fe98c2 100644
--- a/nixos/doc/manual/configuration/network-manager.xml
+++ b/nixos/doc/manual/configuration/network-manager.xml
@@ -15,14 +15,6 @@
   you.
  </para>
 
- <para>
-  All users that should have permission to change network settings must belong
-  to the <code>networkmanager</code> group:
-<programlisting>
-<link linkend="opt-users.users._name__.extraGroups">users.users.alice.extraGroups</link> = [ "networkmanager" ];
-</programlisting>
- </para>
-
  <para>
   NetworkManager is controlled using either <command>nmcli</command> or
   <command>nmtui</command> (curses-based terminal user interface). See their
diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
index 4b1710f3a2b1..9d7de9ae8a68 100644
--- a/nixos/doc/manual/configuration/user-mgmt.xml
+++ b/nixos/doc/manual/configuration/user-mgmt.xml
@@ -14,12 +14,12 @@
   <link linkend="opt-users.users._name__.isNormalUser">isNormalUser</link> = true;
   <link linkend="opt-users.users._name__.home">home</link> = "/home/alice";
   <link linkend="opt-users.users._name__.description">description</link> = "Alice Foobar";
-  <link linkend="opt-users.users._name__.extraGroups">extraGroups</link> = [ "wheel" "networkmanager" ];
+  <link linkend="opt-users.users._name__.extraGroups">extraGroups</link> = [ "wheel" ];
   <link linkend="opt-users.users._name__.openssh.authorizedKeys.keys">openssh.authorizedKeys.keys</link> = [ "ssh-dss AAAAB3Nza... alice@foobar" ];
 };
 </programlisting>
   Note that <literal>alice</literal> is a member of the
-  <literal>wheel</literal> and <literal>networkmanager</literal> groups, which
+  <literal>wheel</literal> group, which
   allows her to use <command>sudo</command> to execute commands as
   <literal>root</literal> and to configure the network, respectively. Also note
   the SSH public key that allows remote logins with the corresponding private
diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
index 247d29d58314..29f283de87ab 100644
--- a/nixos/doc/manual/configuration/wireless.xml
+++ b/nixos/doc/manual/configuration/wireless.xml
@@ -6,9 +6,8 @@
  <title>Wireless Networks</title>
 
  <para>
-  For a desktop installation using NetworkManager (e.g., GNOME), you just have
-  to make sure the user is in the <code>networkmanager</code> group and you can
-  skip the rest of this section on wireless networks.
+  For a desktop installation using NetworkManager (e.g., GNOME) please see the
+  <link linkend="sec-networkmanager">NetworkManager section</link>.
  </para>
 
  <para>
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 4596e163404c..534ce6efb2d9 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -34,7 +34,7 @@ with lib;
     # Use less privileged nixos user
     users.users.nixos = {
       isNormalUser = true;
-      extraGroups = [ "wheel" "networkmanager" "video" ];
+      extraGroups = [ "wheel" "video" ];
       # Allow the graphical user to login without password
       initialHashedPassword = "";
     };
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 90d1032c41b4..79b596562ce7 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -51,32 +51,6 @@ let
     ${cfg.extraConfig}
   '';
 
-  /*
-    [network-manager]
-    Identity=unix-group:networkmanager
-    Action=org.freedesktop.NetworkManager.*
-    ResultAny=yes
-    ResultInactive=no
-    ResultActive=yes
-
-    [modem-manager]
-    Identity=unix-group:networkmanager
-    Action=org.freedesktop.ModemManager*
-    ResultAny=yes
-    ResultInactive=no
-    ResultActive=yes
-  */
-  polkitConf = ''
-    polkit.addRule(function(action, subject) {
-      if (
-        subject.isInGroup("networkmanager")
-        && (action.id.indexOf("org.freedesktop.NetworkManager.") == 0
-            || action.id.indexOf("org.freedesktop.ModemManager")  == 0
-        ))
-          { return polkit.Result.YES; }
-    });
-  '';
-
   ns = xs: pkgs.writeText "nameservers" (
     concatStrings (map (s: "nameserver ${s}\n") xs)
   );
@@ -470,8 +444,6 @@ in {
       })
     ];
 
-    security.polkit.extraConfig = polkitConf;
-
     services.dbus.packages = cfg.packages
       ++ optional cfg.enableStrongSwan pkgs.strongswanNM
       ++ optional (cfg.dns == "dnsmasq") pkgs.dnsmasq;
diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 4e015254658e..86b73bdafac8 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -48,6 +48,8 @@ in stdenv.mkDerivation rec {
     "-Dqt=false"
     # Allow using iwd when configured to do so
     "-Diwd=true"
+    # Allow users to modify system connections
+    "-Dmodify_system=true"
     "-Dlibaudit=yes-disabled-by-default"
   ];
 
