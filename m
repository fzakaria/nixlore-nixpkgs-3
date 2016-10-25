From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reaverwps-t6x: init at 1.5.2
Date: Tue, 25 Oct 2016 20:09:21 +0000
Message-ID: <19869.patch.298c8578d7dc@nixpkgs.nixlore.dev>
In-Reply-To: <19869@nixpkgs.nixlore.dev>
References: <19869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19869/commits/298c8578d7dca7aaec3e4f27b11e96cc70253783
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/reaver-wps-t6x/default.nix     | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/networking/reaver-wps-t6x/default.nix

diff --git a/pkgs/tools/networking/reaver-wps-t6x/default.nix b/pkgs/tools/networking/reaver-wps-t6x/default.nix
new file mode 100644
index 000000000000..59d2b04786da
--- /dev/null
+++ b/pkgs/tools/networking/reaver-wps-t6x/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, libpcap, sqlite, pixiewps }:
+
+stdenv.mkDerivation rec {
+  version = "1.5.2";
+  name = "reaver-wps-t6x-${version}";
+
+  src = fetchFromGitHub {
+    owner = "t6x";
+    repo = "reaver-wps-fork-t6x";
+    rev = "v${version}";
+    sha256 = "0zhlms89ncqz1f1hc22yw9x1s837yv76f1zcjizhgn5h7vp17j4b";
+  };
+
+  buildInputs = [ libpcap sqlite pixiewps ];
+
+  prePatch = "cd src";
+
+  preInstall = "mkdir -p $out/bin";
+
+  meta = {
+    description = "Online and offline brute force attack against WPS";
+    homepage = https://github.com/t6x/reaver-wps-fork-t6x;
+    license = stdenv.lib.licenses.gpl2Plus;
+    platforms = stdenv.lib.platforms.linux;
+    maintainer = stdenv.lib.maintainers.nico202;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7d1a5232c1d..dc6a821667b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3417,6 +3417,8 @@ in
   rtmpdump_gnutls = rtmpdump.override { gnutlsSupport = true; opensslSupport = false; };
 
   reaverwps = callPackage ../tools/networking/reaver-wps {};
+  
+  reaverwps-t6x = callPackage ../tools/networking/reaver-wps-t6x {};
 
   recordmydesktop = callPackage ../applications/video/recordmydesktop { };
 
