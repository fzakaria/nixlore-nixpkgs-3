From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-scripts: init at 0.1
Date: Tue, 14 Jul 2015 18:02:21 +0000
Message-ID: <8816.patch.4f2bcc8ee7d4@nixpkgs.nixlore.dev>
In-Reply-To: <8816@nixpkgs.nixlore.dev>
References: <8816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8816/commits/4f2bcc8ee7d4f90ddc9d109ac24bb929a89a241d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nixos-scripts/default.nix | 26 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/nixos-scripts/default.nix

diff --git a/pkgs/tools/misc/nixos-scripts/default.nix b/pkgs/tools/misc/nixos-scripts/default.nix
new file mode 100644
index 000000000000..8ceb1f268cb6
--- /dev/null
+++ b/pkgs/tools/misc/nixos-scripts/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, mpd_clientlib, curl, glib, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  version = "0.1";
+  name = "nixos-scripts-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/matthiasbeyer/nixos-scripts/archive/v${version}.tar.gz";
+    sha256 = "172kp9jibkyfdz3ajqga8k4jfdgr2db21zhw5kankz5lnfb4yv2q";
+  };
+
+  buildInputs = [ ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./nix-* $out/bin/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Utility scripts for working with nixos tools";
+    homepage = https://github.com/matthiasbeyer/nixos-scripts;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b294e259290..87795332f726 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8955,6 +8955,8 @@ let
 
   myserver = callPackage ../servers/http/myserver { };
 
+  nixos-scripts = callPackage ../tools/misc/nixos-scripts { };
+
   nginx = callPackage ../servers/http/nginx {
     rtmp        = true;
     fullWebDAV  = true;
