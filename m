From: "Christoph-Simon Senjak" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gbsplay: init at version 2016-12-17
Date: Wed, 25 Jan 2017 21:06:11 +0000
Message-ID: <22146.patch.74e6aa7de608@nixpkgs.nixlore.dev>
In-Reply-To: <22146@nixpkgs.nixlore.dev>
References: <22146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22146/commits/74e6aa7de608f1ea62a67dc9dfb7f09db6b64633
X-GitHub-Login: dasuxullebt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gbsplay/default.nix | 36 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/audio/gbsplay/default.nix

diff --git a/pkgs/applications/audio/gbsplay/default.nix b/pkgs/applications/audio/gbsplay/default.nix
new file mode 100644
index 000000000000..b49be827d83f
--- /dev/null
+++ b/pkgs/applications/audio/gbsplay/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, libpulseaudio }:
+
+stdenv.mkDerivation {
+  name = "gbsplay-2016-12-17";
+
+  src = fetchFromGitHub {
+    owner = "mmitch";
+    repo = "gbsplay";
+    rev = "2c4486e17fd4f4cdea8c3fd79ae898c892616b70";
+    sha256 = "1214j67sr87zfhvym41cw2g823fmqh4hr451r7y1s9ql3jpjqhpz";
+  };
+
+  buildInputs = [ libpulseaudio ];
+
+  #CFLAGS = "-I${libpulseaudio}/include";
+  #LDFLAGS = "-L${libpulseaudio}/lib";
+
+#  preConfigure = ''
+#    sed -i "s:check_include pulse/simple.h:check_include pulse/simple.h ${libpulseaudio}/include:" ./configure;
+#  '';
+  
+  configureFlagsArray = [
+   "--without-test" "--without-contrib" "--disable-devdsp"
+   "--enable-pulse" "--disable-alsa" "--disable-midi" "--disable-nas"
+   "--disable-dsound" "--disable-i18n"
+   ];
+
+   makeFlagsArray = [ "tests=" ];
+
+
+  meta = with stdenv.lib; {
+    description = "gameboy sound player";
+    license = licenses.gpl1;
+    maintainers = with maintainers; [ dasuxullebt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0189355fdc2..23bd19396eb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -862,6 +862,8 @@ with pkgs;
 
   fzy = callPackage ../tools/misc/fzy { };
 
+  gbsplay = callPackage ../applications/audio/gbsplay { };
+
   gdrivefs = python27Packages.gdrivefs;
 
   go-dependency-manager = callPackage ../development/tools/gdm { };
