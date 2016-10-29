From: "Hans-Christian Esperer" <hc@hcesperer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peervpn: init at 0.044
Date: Sat, 29 Oct 2016 14:03:06 +0000
Message-ID: <19971.patch.80c983fc6b17@nixpkgs.nixlore.dev>
In-Reply-To: <19971@nixpkgs.nixlore.dev>
References: <19971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19971/commits/80c983fc6b1783b81a588b4c3853b7583b796227
X-GitHub-Login: hce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/peervpn/default.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/networking/peervpn/default.nix

diff --git a/pkgs/tools/networking/peervpn/default.nix b/pkgs/tools/networking/peervpn/default.nix
new file mode 100644
index 000000000000..289dec6de568
--- /dev/null
+++ b/pkgs/tools/networking/peervpn/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, openssl
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  major = "0";
+  minor = "044";
+  name = "peervpn-${major}.${minor}";
+
+  src = fetchurl {
+    url = "https://peervpn.net/files/peervpn-${major}-${minor}.tar.gz";
+    sha256 = "14l3xlps23g9r202b385d8p9rsxrhkcmbd5fp22zz5bdjp7da0j4";
+  };
+
+
+  buildInputs = [ zlib openssl ];
+
+  installPhase = "install -D peervpn $out/bin/peervpn";
+
+  meta = with stdenv; {
+    description = "An open source peer-to-peer VPN";
+    homepage = https://peervpn.net;
+    maintainers = with lib.maintainers; [ hce ];
+    platforms = lib.platforms.unix;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc0d7f1f6063..15179de4bf7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17469,4 +17469,6 @@ in
   nitrokey-app = callPackage ../tools/security/nitrokey-app { };
 
   fpm2 = callPackage ../tools/security/fpm2 { };
+
+  peervpn = callPackage ../tools/networking/peervpn { };
 }
