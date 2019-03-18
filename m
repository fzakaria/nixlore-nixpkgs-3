From: =?utf-8?q?=D0=90=D0=BB=D0=B5=D0=BA=D1=81=D0=B0=D0=BD=D0=B4=D1=80_=D0=91?= =?utf-8?q?=D0=B0=D0=BD=D1=82=D1=8C=D0=B5=D0=B2?= <balsoft@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gtk-wave-cleaner: init at 0.22-01
Date: Mon, 18 Mar 2019 19:01:07 +0000
Message-ID: <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
In-Reply-To: <57870@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870/commits/477ce317900197f9880576c6d6f19a4ba14976ac
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/gtk-wave-cleaner/default.nix        | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/audio/gtk-wave-cleaner/default.nix

diff --git a/pkgs/applications/audio/gtk-wave-cleaner/default.nix b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
new file mode 100644
index 000000000000..76e6128adc6e
--- /dev/null
+++ b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
@@ -0,0 +1,59 @@
+{
+  fetchFromGitHub,
+  stdenv, gnumake, autoconf, automake, pkgconfig,
+  libsndfile, gtk2, fftw,
+  pulseSupport ? stdenv.config.pulseaudio or false, alsaSupport ? true, 
+  libpulseaudio ? null, pulseaudio ? null, alsaLib ? null,
+  cliSupport ? true, perl ? null,
+  xdgSupport ? true, xdg_utils ? null
+}:
+
+assert pulseSupport || alsaSupport || (builtins.match ".*-darwin" stdenv.system != null);
+assert pulseSupport -> libpulseaudio != null && pulseaudio != null;
+assert alsaSupport  -> alsaLib != null;
+assert cliSupport   -> perl != null;
+assert xdgSupport   -> xdg_utils != null;
+
+stdenv.mkDerivation rec {
+
+  pname = "gtk-wave-cleaner";
+
+  version = "0.22-01";
+
+  src = fetchFromGitHub {
+    owner = "AlisterH";
+    repo = "gwc";
+    rev = "eade82cf01270421973f955d82b91db479c58dbd";
+    sha256 = "1argcaaank7ds16r4f9w193897pwg6y5yw5pd3jm2xkxhblkz6pd";
+  };
+
+  nativeBuildInputs = [
+    gnumake 
+    pkgconfig 
+    autoconf 
+    automake 
+  ];
+
+  preConfigure = "autoreconf -i";
+
+  configureFlags = stdenv.lib.optional pulseSupport "--enable-pa"
+                   ++ stdenv.lib.optional (! alsaSupport) "--disable-alsa";
+
+  buildInputs = with stdenv.lib; [ 
+    libsndfile 
+    gtk2 
+    fftw
+  ] ++ optional pulseSupport pulseaudio
+    ++ optional alsaSupport alsaLib
+    ++ optional cliSupport perl
+    ++ optional xdgSupport xdg_utils;
+
+  meta = with stdenv.lib; {
+    description = "A gui application to remove noise (hiss, pops and clicks) from audio files in WAV and similar formats";
+    maintainers = [ maintainers.balsoft ];
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    homepage = "http://gwc.sourceforge.net/";
+    downloadPage = "https://github.com/AlisterH/gwc/releases";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35a03a448c43..3b8b0a9ad5ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3230,6 +3230,8 @@ in
 
   gtk-vnc = callPackage ../tools/admin/gtk-vnc {};
 
+  gtk-wave-cleaner = callPackage ../applications/audio/gtk-wave-cleaner { };
+
   gtmess = callPackage ../applications/networking/instant-messengers/gtmess { };
 
   gup = callPackage ../development/tools/build-managers/gup {};
