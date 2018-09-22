From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spotifyd: init at 0.2.2
Date: Sat, 22 Sep 2018 16:40:29 +0000
Message-ID: <47172.patch.714034d8c9ce@nixpkgs.nixlore.dev>
In-Reply-To: <47172@nixpkgs.nixlore.dev>
References: <47172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47172/commits/714034d8c9cee30c3c713ccec53256fe96196f3f
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotifyd/default.nix | 31 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/audio/spotifyd/default.nix

diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
new file mode 100644
index 000000000000..610b4cba8776
--- /dev/null
+++ b/pkgs/applications/audio/spotifyd/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, rustPlatform , fetchFromGitHub,
+openssl, alsaLib, pkgconfig,
+withPulseAudio ? false, libpulseaudio,
+withDbusMpris ? false, dbus }:
+rustPlatform.buildRustPackage rec {
+  name = "spotifyd-${version}";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "Spotifyd";
+    repo = "spotifyd";
+    rev = "v${version}";
+    sha256 = "0xdv8c4nb427b81r57srcqn3gylblxfs8hbk1x3ckjsxzwn8vj9l";
+  };
+
+  buildInputs = [ openssl alsaLib pkgconfig ]
+  ++ (lib.optional withPulseAudio libpulseaudio)
+  ++ (lib.optional withDbusMpris dbus);
+
+  cargoSha256 = "1gbgirng21ak0kl3fiyr6lxwzrjd5v79gcrbzf941nb8y8rlvz7a";
+
+  cargoBuildFlags = [ "--features" "${lib.optionalString withPulseAudio "pulseaudio_backend"} ${lib.optionalString withDbusMpris "dbus_mpris"}" ];
+
+  meta = with stdenv.lib; {
+    description = "A spotify daemon";
+    homepage = https://github.com/Spotifyd/spotifyd;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.bobvanderlinden ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7acf0e4df12f..f15647bac9f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18720,6 +18720,10 @@ with pkgs;
     };
   };
 
+  spotifyd = callPackage ../applications/audio/spotifyd {
+    withPulseAudio = config.pulseaudio or true;
+  };
+
   libspotify = callPackage ../development/libraries/libspotify {
     apiKey = config.libspotify.apiKey or null;
   };
