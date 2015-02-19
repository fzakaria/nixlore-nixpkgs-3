From: "Suvash Thapaliya" <suvash@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Mosquitto MQTT server package
Date: Thu, 19 Feb 2015 22:56:46 +0000
Message-ID: <6464.patch.81588746aa24@nixpkgs.nixlore.dev>
In-Reply-To: <6464@nixpkgs.nixlore.dev>
References: <6464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6464/commits/81588746aa2462a497e7cd23138d6aa9dfc96e08
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as of now it is just built and copied to the right place so that
the server can be run.  hopefully i will be tweaking with the
configuration files in the future and tweak this a bit more
---
 pkgs/servers/mqtt/mosquitto/default.nix | 30 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/mqtt/mosquitto/default.nix

diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
new file mode 100644
index 000000000000..4fdb475d89b8
--- /dev/null
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, openssl, libuuid }:
+
+stdenv.mkDerivation rec {
+  pname = "mosquitto";
+  version = "1.4";
+
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = http://mosquitto.org/files/source/mosquitto-1.4.tar.gz;
+    sha256 = "1imw5ps0cqda41b574k8hgz9gdr8yy58f76fg8gw14pdnvf3l7sr";
+  };
+
+  buildInputs = [ openssl libuuid ];
+
+  buildFlags = "mosquitto";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/mosquitto $out/bin/
+  '';
+
+  meta = {
+    homepage = http://mosquitto.org/;
+    description = "An open source MQTT v3.1/3.1.1 broker";
+    platforms = stdenv.lib.platforms.unix;
+    # http://www.eclipse.org/legal/epl-v10.html (free software, copyleft)
+    license = stdenv.lib.licenses.epl10;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 766d2a3a3cc6..b87d06075672 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6789,6 +6789,8 @@ let
 
   movit = callPackage ../development/libraries/movit { };
 
+  mosquitto = callPackage ../servers/mqtt/mosquitto { };
+
   mps = callPackage ../development/libraries/mps { };
 
   libmpeg2 = callPackage ../development/libraries/libmpeg2 { };
