From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librespot: init a 0.1.1
Date: Mon, 27 Apr 2020 07:54:04 +0000
Message-ID: <86105.patch.cf2b67e78038@nixpkgs.nixlore.dev>
In-Reply-To: <86105@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105/commits/cf2b67e7803864acdd5dc79d7db57bcd2827ed24
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/librespot/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/audio/librespot/default.nix

diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
new file mode 100644
index 000000000000..19b97c0985c8
--- /dev/null
+++ b/pkgs/applications/audio/librespot/default.nix
@@ -0,0 +1,40 @@
+{lib, fetchFromGitHub, pkgs, alsaLib,
+withALSA ? false,
+withPulseAudio ? true, libpulseaudio ? null,
+withPortAudio ? false, portaudio ? null,
+pkgconfig, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "librespot";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "librespot-org";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1sdbjv8w2mfpv82rx5iy4s532l1767vmlrg9d8khnvh8vrm2lshy";
+  };
+
+  cargoSha256 = "0zi50imjvalwl6pxl35qrmbg74j5xdfaws8v69am4g9agbfjvlms";
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [ alsaLib ]
+    ++ lib.optional withPulseAudio libpulseaudio
+    ++ lib.optional withPortAudio portaudio;
+
+  cargoBuildFlags = [
+      "--no-default-features"
+      "--features"
+      "${lib.optionalString withALSA "alsa-backend,"}${lib.optionalString withPulseAudio "pulseaudio-backend,"}${lib.optionalString withPortAudio "portaudio-backend"}"
+    ];
+
+  meta = with lib; {
+    description = "Open Source Spotify client library";
+    homepage = "https://github.com/librespot-org/librespot";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ Scriptkiddi ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02a3f8ff8903..8bff02beed67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20014,6 +20014,12 @@ in
 
   leftwm = callPackage ../applications/window-managers/leftwm { };
 
+  librespot = callPackage ../applications/audio/librespot {
+    withALSA = stdenv.isLinux;
+    withPulseAudio = config.pulseaudio or stdenv.isLinux;
+    withPortAudio = stdenv.isDarwin;
+  };
+
   lwm = callPackage ../applications/window-managers/lwm { };
 
   musikcube = callPackage ../applications/audio/musikcube {};
