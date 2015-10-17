From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] create_ap: init at 0.1
Date: Sat, 17 Oct 2015 19:18:42 +0000
Message-ID: <10439.patch.2475af7dd1c8@nixpkgs.nixlore.dev>
In-Reply-To: <10439@nixpkgs.nixlore.dev>
References: <10439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10439/commits/2475af7dd1c87a959737fad3cb9b82c0d1c0c539
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/create_ap/default.nix | 38 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/misc/create_ap/default.nix

diff --git a/pkgs/applications/misc/create_ap/default.nix b/pkgs/applications/misc/create_ap/default.nix
new file mode 100644
index 000000000000..785a23d61b09
--- /dev/null
+++ b/pkgs/applications/misc/create_ap/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl, bash, utillinux, procps-ng, hostapd, iproute, iw,
+haveged, dnsmasq, iptables }:
+
+stdenv.mkDerivation rec {
+  version = "0.1";
+  name = "create_ap-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/oblique/create_ap/archive/v${version}.tar.gz";
+    sha256 = "0s8sf91pq9lpbj0w00v6lszgq2qc5xd9c1k4yaiyw4sqfx9x5hjx";
+  };
+
+  buildInputs = [ bash
+                  utillinux
+                  procps-ng
+                  hostapd
+                  iproute
+                  iw
+                  haveged
+                  dnsmasq
+                  iptables
+                ];
+
+  buildPhase = "";
+
+  installPhase = ''
+    mkdir $out/{bin,share/bash-completion/completions} -p
+    cp create_ap $out/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/oblique/create_ap";
+    description = "creates a NATed or Bridged WiFi Access Point";
+    license = stdenv.lib.licenses.bsdOriginal;
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 341acaf3a360..fdbdc48c0032 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -802,6 +802,8 @@ let
     tileMode = false;
   };
 
+  create_ap = callPackage ../applications/misc/create_ap { };
+
   contacts = callPackage ../tools/misc/contacts { };
 
   datamash = callPackage ../tools/misc/datamash { };
