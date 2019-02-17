From: "John Grosen" <jmgrosen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] spotifyd: init at 2.2.4
Date: Sun, 17 Feb 2019 00:30:20 +0000
Message-ID: <55923.patch.928b4a2cf102@nixpkgs.nixlore.dev>
In-Reply-To: <55923@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923/commits/928b4a2cf102b011b3c69d308f4434c73586b981
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotifyd/default.nix  | 38 +++++++++++++++
 .../audio/spotifyd/noavxcrypto.patch          | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/applications/audio/spotifyd/default.nix
 create mode 100644 pkgs/applications/audio/spotifyd/noavxcrypto.patch

diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
new file mode 100644
index 000000000000..6ce124686172
--- /dev/null
+++ b/pkgs/applications/audio/spotifyd/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig, openssl
+, withALSA ? true, alsaLib ? null
+, withPulseAudio ? false, libpulseaudio ? null
+}:
+
+rustPlatform.buildRustPackage rec {
+  name = "spotifyd-${version}";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "Spotifyd";
+    repo = "spotifyd";
+    rev = "v${version}";
+    sha256 = "0nmi33wvagmasxb59jwhlgdqlh8gfmqgwib16k1wx885qhx9yg30";
+  };
+
+  cargoPatches = [ ./noavxcrypto.patch ];
+
+  cargoSha256 = "09vial0psmh39j20ikmfldidl505jnpfnqa8ybszrf2pvrhszsgq";
+
+  cargoBuildFlags = [
+    "--no-default-features"
+    "--features"
+    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}"
+  ];
+
+  buildInputs = [ pkgconfig openssl ]
+    ++ stdenv.lib.optional withALSA alsaLib
+    ++ stdenv.lib.optional withPulseAudio libpulseaudio;
+
+  meta = with stdenv.lib; {
+    description = "An open source Spotify client running as a UNIX daemon.";
+    homepage = https://github.com/Spotifyd/spotifyd;
+    license = with licenses; [ gpl3 ];
+    maintainers = [ maintainers.jmgrosen ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/audio/spotifyd/noavxcrypto.patch b/pkgs/applications/audio/spotifyd/noavxcrypto.patch
new file mode 100644
index 000000000000..839289f5e818
--- /dev/null
+++ b/pkgs/applications/audio/spotifyd/noavxcrypto.patch
@@ -0,0 +1,48 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 3b44f66..71c7b2c 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1672,7 +1672,7 @@ dependencies = [
+ [[package]]
+ name = "rust-crypto"
+ version = "0.2.36"
+-source = "git+https://github.com/awmath/rust-crypto.git?branch=avx2#394c247254dbe2ac5d44483232cf335d10cf0260"
++source = "registry+https://github.com/rust-lang/crates.io-index"
+ dependencies = [
+  "gcc 0.3.55 (registry+https://github.com/rust-lang/crates.io-index)",
+  "libc 0.2.48 (registry+https://github.com/rust-lang/crates.io-index)",
+@@ -1681,12 +1681,6 @@ dependencies = [
+  "time 0.1.42 (registry+https://github.com/rust-lang/crates.io-index)",
+ ]
+ 
+-[[package]]
+-name = "rust-crypto"
+-version = "0.2.36"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-replace = "rust-crypto 0.2.36 (git+https://github.com/awmath/rust-crypto.git?branch=avx2)"
+-
+ [[package]]
+ name = "rust-ini"
+ version = "0.10.3"
+@@ -2780,7 +2774,6 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ "checksum reqwest 0.9.9 (registry+https://github.com/rust-lang/crates.io-index)" = "09d6e187a58d923ee132fcda141c94e716bcfe301c2ea2bef5c81536e0085376"
+ "checksum rpassword 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)" = "ec4bdede957362ec6fdd550f7e79c6d14cad2bc26b2d062786234c6ee0cb27bb"
+ "checksum rspotify 0.2.5 (registry+https://github.com/rust-lang/crates.io-index)" = "dee05e47d9aed6b35d9666d80c6b0d4d7ca6253e7a88464410a85dba1a8cd63d"
+-"checksum rust-crypto 0.2.36 (git+https://github.com/awmath/rust-crypto.git?branch=avx2)" = "<none>"
+ "checksum rust-crypto 0.2.36 (registry+https://github.com/rust-lang/crates.io-index)" = "f76d05d3993fd5f4af9434e8e436db163a12a9d40e1a58a726f27a01dfd12a2a"
+ "checksum rust-ini 0.10.3 (registry+https://github.com/rust-lang/crates.io-index)" = "8a654c5bda722c699be6b0fe4c0d90de218928da5b724c3e467fc48865c37263"
+ "checksum rustc-demangle 0.1.13 (registry+https://github.com/rust-lang/crates.io-index)" = "adacaae16d02b6ec37fdc7acfcddf365978de76d1983d3ee22afc260e1ca9619"
+diff --git a/Cargo.toml b/Cargo.toml
+index b10b164..9d6eccf 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -24,9 +24,6 @@ rspotify = "0.2.5"
+ chrono = "0.4"
+ alsa = { version = "0.2", optional = true }
+ 
+-[replace]
+-"rust-crypto:0.2.36" = { git = "https://github.com/awmath/rust-crypto.git", branch = "avx2" }
+-
+ [dependencies.librespot]
+ git = "https://github.com/librespot-org/librespot.git"
+ default-features = false
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89bee18ae0aa..28a56c9fc255 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19414,6 +19414,10 @@ in
     };
   };
 
+  spotifyd = callPackage ../applications/audio/spotifyd {
+    withPulseAudio = config.pulseaudio or true;
+  };
+
   libspotify = callPackage ../development/libraries/libspotify (config.libspotify or {});
 
   sourcetrail = callPackage ../development/tools/sourcetrail { };
