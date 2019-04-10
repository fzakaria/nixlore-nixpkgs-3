From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mkchromecast: init at 5872a246f0610b74fc2b197eb02dc91b96fb68cc
Date: Wed, 10 Apr 2019 21:31:35 +0000
Message-ID: <59280.patch.ffa9317a923e@nixpkgs.nixlore.dev>
In-Reply-To: <59280@nixpkgs.nixlore.dev>
References: <59280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59280/commits/ffa9317a923e28e01d2f053fc7ac37c88cde9319
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/mkchromecast/default.nix             | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/mkchromecast/default.nix

diff --git a/pkgs/applications/misc/mkchromecast/default.nix b/pkgs/applications/misc/mkchromecast/default.nix
new file mode 100644
index 000000000000..d269a1d4018d
--- /dev/null
+++ b/pkgs/applications/misc/mkchromecast/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, buildPythonApplication, pulseaudio
+, PyChromecast, psutil, mutagen, flask, pyqt5, netifaces, requests, soco
+, vorbis-tools, sox, lame, flac, faac, ffmpeg }:
+buildPythonApplication rec {
+  pname = "mkchromecast";
+  version = "5872a246f0610b74fc2b197eb02dc91b96fb68cc";
+  src = fetchFromGitHub {
+    owner  = "muammar";
+    repo   = "mkchromecast";
+    rev    = version;
+    sha256 = "05ldgx583s4b3qqn2r3sj7wjmfdqndkm59g2bwdkpz7pbcahkfmr";
+  };
+
+  propagatedBuildInputs = [
+    PyChromecast psutil mutagen flask pyqt5 netifaces requests soco
+    pulseaudio vorbis-tools sox lame flac faac ffmpeg
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = https://mkchromecast.com/;
+    description = "Cast macOS and Linux Audio/Video to your Google Cast and Sonos Devices";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bobvanderlinden ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d66a2c778d66..4becbae4a3bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21930,6 +21930,10 @@ in
 
   m4rie = callPackage ../development/libraries/science/math/m4rie { };
 
+  mkchromecast = callPackage ../applications/misc/mkchromecast {
+    inherit (python3Packages) buildPythonApplication PyChromecast psutil mutagen flask pyqt5 netifaces requests soco;
+  };
+
   mkl = callPackage ../development/libraries/science/math/mkl { };
 
   nasc = callPackage ../applications/science/math/nasc { };
