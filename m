From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] zeronet: init at 0.6.0
Date: Tue, 21 Nov 2017 20:53:26 +0000
Message-ID: <31910.patch.7774bfbdfb2b@nixpkgs.nixlore.dev>
In-Reply-To: <31910@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910/commits/7774bfbdfb2b85134e71350e8f12065c8e8120a3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/zeronet/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/networking/zeronet/default.nix

diff --git a/pkgs/applications/networking/zeronet/default.nix b/pkgs/applications/networking/zeronet/default.nix
new file mode 100644
index 000000000000..54b1db7831a8
--- /dev/null
+++ b/pkgs/applications/networking/zeronet/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, pythonPackages, musl }:
+
+pythonPackages.buildPythonApplication rec {
+  version = "0.6.0";
+  name = "zeronet-${version}";
+
+  src = fetchFromGitHub {
+    owner = "HelloZeroNet";
+    repo = "ZeroNet";
+    rev = "v${version}";
+    sha256 = "0qzfm4k63rfxqz72c70d67yrp8jdndsfm891k0drd0prr0fm2fhw";
+  };
+
+  buildInputs = with pythonPackages; [ gevent msgpack ];
+
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
+
+  installPhase = ''
+    mkdir $out/bin -p
+    cp ./* -r $out/bin
+  '';
+
+  meta = {
+    description = "Decentralized websites using Bitcoin crypto and BitTorrent network";
+    homepage = https://zeronet.io/;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd309f4c1bf6..fef39690e0be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5285,6 +5285,8 @@ with pkgs;
 
   zdelta = callPackage ../tools/compression/zdelta { };
 
+  zeronet = callPackage ../applications/networking/zeronet { };
+
   zerotierone = callPackage ../tools/networking/zerotierone { };
 
   zerofree = callPackage ../tools/filesystems/zerofree { };
