From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] create_ap: init at 0.4.6
Date: Tue, 15 Jan 2019 20:39:39 +0000
Message-ID: <54000.patch.3f8973139471@nixpkgs.nixlore.dev>
In-Reply-To: <54000@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000/commits/3f897313947115ca15ec145e76ce94b43cd939ee
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/create_ap/default.nix  | 93 ++++++++++++++++++++
 pkgs/tools/networking/create_ap/noroot.patch | 27 ++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/tools/networking/create_ap/default.nix
 create mode 100644 pkgs/tools/networking/create_ap/noroot.patch

diff --git a/pkgs/tools/networking/create_ap/default.nix b/pkgs/tools/networking/create_ap/default.nix
new file mode 100644
index 000000000000..6699a59b7203
--- /dev/null
+++ b/pkgs/tools/networking/create_ap/default.nix
@@ -0,0 +1,93 @@
+{ stdenv, pkgs, fetchFromGitHub, iw, procps, hostapd, iproute, getopt, bash
+, dnsmasq, iptables, coreutils, gnugrep, gnused, gawk, which, flock
+
+, haveged ? null
+, networkmanager ? null
+# for iwconfig
+, wirelesstools ? null
+
+# To fall back to haveged if entropy is low.
+#
+# Defaulting to false because not having it does not break things.
+# If it is really needed, warnings will be logged to journal.
+, useHaveged ? false
+
+# nmcli is not required for create_ap.
+# (defaulting to true because it is very likely already present)
+, useNetworkManager ? true
+
+# You only need this if 'iw' can not recognize your adapter
+, useWirelessTools ? true }:
+
+assert useHaveged        -> !isNull haveged;
+assert useNetworkManager -> !isNull networkmanager;
+assert useWirelessTools  -> !isNull wirelesstools;
+
+with stdenv.lib;
+with stdenv.lib.lists;
+
+let binPath = makeBinPath ([ iw procps hostapd iproute getopt bash dnsmasq
+  iptables coreutils which flock gnugrep gnused gawk ]
+  ++ optional useHaveged        haveged
+  ++ optional useNetworkManager networkmanager
+  ++ optional useWirelessTools  wirelesstools);
+in
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  version = "0.4.6";
+  pname = "create_ap";
+
+  src = fetchFromGitHub {
+    owner = "oblique";
+    repo = "create_ap";
+    rev = "v${version}";
+    sha256 = "0wwwdc63vg987512nac46h91lg0a1gzigdqrgijk4b4andr94cp4";
+  };
+
+  nativeBuildInputs = [ pkgs.makeWrapper ];
+
+  patches = [ ./noroot.patch ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    mv create_ap $out/bin/create_ap
+    wrapProgram $out/bin/create_ap --prefix PATH : ${binPath}
+  '';
+
+  meta = {
+    homepage = https://github.com/oblique/create_ap;
+    description = "Creates a NATed or Bridged WiFi Access Point";
+    longDescription = ''
+    Features:
+
+    - Create an AP (Access Point) at any channel.
+    - Choose one of the following encryptions: WPA, WPA2, WPA/WPA2, Open (no encryption).
+    - Hide your SSID.
+    - Disable communication between clients (client isolation).
+    - IEEE 802.11n & 802.11ac support
+    - Internet sharing methods: NATed or Bridged or None (no Internet sharing).
+    - Choose the AP Gateway IP (only for 'NATed' and 'None' Internet sharing methods).
+    - You can create an AP with the same interface you are getting your Internet connection.
+    - You can pass your SSID and password through pipe or through arguments (see examples).
+
+    See <link xlink:href="https://github.com/oblique/create_ap"/> for details.
+
+    Example service configuration:
+
+    services.create_ap = {
+      enable = true;
+      wifi-iface = "wlan0";
+      internet-iface = "eth0";
+      gateway = "10.0.0.1";
+      ssid = "MyAccessPoint";
+      passphrase = "12345678";
+    };
+    '';
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ klntsky ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/networking/create_ap/noroot.patch b/pkgs/tools/networking/create_ap/noroot.patch
new file mode 100644
index 000000000000..d3da19611f0e
--- /dev/null
+++ b/pkgs/tools/networking/create_ap/noroot.patch
@@ -0,0 +1,27 @@
+diff --git a/create_ap b/create_ap
+index 8fa6671..3949c75 100755
+--- a/create_ap
++++ b/create_ap
+@@ -138,10 +138,6 @@ init_lock() {
+     eval "exec $LOCK_FD>$LOCK_FILE" > /dev/null 2>&1 || return 1
+     umask $SCRIPT_UMASK
+ 
+-    # there is a case where lock file was created from a normal
+-    # user. change the owner to root as soon as we can.
+-    [[ $(id -u) -eq 0 ]] && chown 0:0 $LOCK_FILE
+-
+     # create mutex counter lock file
+     echo 0 > $COUNTER_LOCK_FILE
+ 
+@@ -1267,11 +1263,6 @@ if [[ -n "$LIST_CLIENTS_ID" ]]; then
+     exit 0
+ fi
+ 
+-if [[ $(id -u) -ne 0 ]]; then
+-    echo "You must run it as root." >&2
+-    exit 1
+-fi
+-
+ if [[ -n "$STOP_ID" ]]; then
+     echo "Trying to kill $PROGNAME instance associated with $STOP_ID..."
+     send_stop "$STOP_ID"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58f114d1b1ae..a7d8880abae4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -813,6 +813,8 @@ in
 
   cue = callPackage ../development/tools/cue { };
 
+  create_ap = callPackage ../tools/networking/create_ap { };
+
   deskew = callPackage ../applications/graphics/deskew { };
 
   detect-secrets = python3Packages.callPackage ../development/tools/detect-secrets { };
