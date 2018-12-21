From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <suhr@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deadbeef/plugins: add the waveform seekbar plugin (fixes https://github.com/NixOS/nixpkgs/issues/52612)
Date: Fri, 21 Dec 2018 11:05:09 +0000
Message-ID: <52617.patch.cf190db23fac@nixpkgs.nixlore.dev>
In-Reply-To: <52617@nixpkgs.nixlore.dev>
References: <52617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52617/commits/cf190db23fac7164dda01a608978f5f004a6ff06
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/deadbeef/plugins/waveform.nix       | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/audio/deadbeef/plugins/waveform.nix

diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform.nix b/pkgs/applications/audio/deadbeef/plugins/waveform.nix
new file mode 100644
index 000000000000..c3b9d7fdaee9
--- /dev/null
+++ b/pkgs/applications/audio/deadbeef/plugins/waveform.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, deadbeef, pkgconfig, glib, gtk3, sqlite }:
+
+stdenv.mkDerivation rec {
+  name = "deadbeef-waveform-seekbar-gtk3-plugin-${version}";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "cboxdoerfer";
+    repo = "ddb_waveform_seekbar";
+    rev = "v${version}";
+#    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ deadbeef glib gtk3 sqlite ];
+
+  buildFlags = [ "gtk3" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/deadbeef
+    cp gtk3/ddb_misc_waveform_GTK3.so $out/lib/deadbeef
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Waveform Seekbar plugin for DeaDBeeF audio player";
+    homepage = https://github.com/cboxdoerfer/ddb_waveform_seekbar;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7082c1ff536a..e136ba957f27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16436,6 +16436,7 @@ in
     infobar = callPackage ../applications/audio/deadbeef/plugins/infobar.nix { };
     mpris2 = callPackage ../applications/audio/deadbeef/plugins/mpris2.nix { };
     opus = callPackage ../applications/audio/deadbeef/plugins/opus.nix { };
+    waveform = callPackage ../applications/audio/deadbeef/plugins/waveform.nix { };
   };
 
   deadbeef-with-plugins = callPackage ../applications/audio/deadbeef/wrapper.nix {
