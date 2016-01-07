From: "Mateusz Czaplinski" <czapkofan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] network-manager: declarative config
Date: Thu, 07 Jan 2016 23:37:37 +0000
Message-ID: <12219.patch.916d38886719@nixpkgs.nixlore.dev>
In-Reply-To: <12219@nixpkgs.nixlore.dev>
References: <12219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12219/commits/916d38886719da7a76829c156d24e144033f04f0
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/network-manager.xml  |  9 +++++++++
 nixos/doc/manual/configuration/wireless.xml   | 12 ++++++++---
 .../services/networking/networkmanager.nix    | 20 +++++++++++++++++++
 3 files changed, 38 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
index b7e47b8729f3..8e801688d1c7 100644
--- a/nixos/doc/manual/configuration/network-manager.xml
+++ b/nixos/doc/manual/configuration/network-manager.xml
@@ -24,4 +24,13 @@ must belong to the <code>networkmanager</code> group.</para>
 you can still connect to the wireless networks using
 NetworkManager.</para></note>
 
+<para>To enable easy configuration of simple wireless networks, NetworkManager
+configuration supports the same declarative syntax as used by wpa_supplicant
+(see <xref linkend="ex-wireless-networks"/>).</para>
+
+<note><para>For networks configured declaratively, any changes made dynamically
+on running system via NetworkManager's GUI or the <code>nmcli</code>
+command-line tool are not persisted on reboot or
+<code>nixos-rebuild</code>.</para></note>
+
 </section>
diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
index e4560f2da36b..bae22dec58f5 100644
--- a/nixos/doc/manual/configuration/wireless.xml
+++ b/nixos/doc/manual/configuration/wireless.xml
@@ -18,7 +18,13 @@ NixOS will start wpa_supplicant for you if you enable this setting:
 networking.wireless.enable = true;
 </programlisting>
 
-NixOS lets you specify networks for wpa_supplicant declaratively:
+NixOS lets you specify networks for wpa_supplicant declaratively, as shown in
+<xref linkend="ex-wireless-networks"/>. Be aware that keys will be written to
+the nix store in plaintext!
+</para>
+
+<example xml:id="ex-wireless-networks">
+<title>Declarative configuration of wireless networks</title>
 <programlisting>
 networking.wireless.networks = {
   echelon = {
@@ -27,9 +33,9 @@ networking.wireless.networks = {
   "free.wifi" = {};
 }
 </programlisting>
+</example>
 
-Be aware that keys will be written to the nix store in plaintext!
-
+<para>
 When no networks are set, it will default to using a configuration file at
 <literal>/etc/wpa_supplicant.conf</literal>. You should edit this file
 yourself to define wireless networks, WPA keys and so on (see
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 8ab4cfcc114a..bf20584535be 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -72,6 +72,25 @@ let
     ${coreutils}/bin/rm -f $tmp $tmp.ns
   '';
 
+  createWifi = ssid: opt: {
+    # TODO(akavel): find out how to make sure that user's custom/changed files won't be overridden by those below?
+    target = "NetworkManager/system-connections/__${ssid}";
+    mode = "0400";
+    text = ''
+      [connection]
+      type=wifi
+      id=${ssid}
+
+      [wifi]
+      ssid=${ssid}
+
+      [wifi-security]
+      ${optionalString (opt.psk != null) ''
+      key-mgmt=wpa-psk
+      psk=${opt.psk}''}
+    '';
+  };
+
   dispatcherTypesSubdirMap = {
     "basic" = "";
     "pre-up" = "pre-up.d/";
@@ -210,6 +229,7 @@ in {
            { source = overrideNameserversScript;
              target = "NetworkManager/dispatcher.d/02overridedns";
            }
+      ++ mapAttrsToList createWifi config.networking.wireless.networks
       ++ lib.imap (i: s: {
         text = s.source;
         target = "NetworkManager/dispatcher.d/${dispatcherTypesSubdirMap.${s.type}}03userscript${lib.fixedWidthNumber 4 i}";
