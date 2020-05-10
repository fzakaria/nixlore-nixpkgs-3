From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] WIP updates.
Date: Sun, 10 May 2020 10:13:35 +0000
Message-ID: <87479.patch.f9499ce57290@nixpkgs.nixlore.dev>
In-Reply-To: <87479@nixpkgs.nixlore.dev>
References: <87479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87479/commits/f9499ce57290dbbb601f10665b9dacab861632bb
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/arduino/arduino-core/default.nix |  2 +-
 .../arduino/arduino-core/downloads.nix           | 16 +++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
index 2d270cdf7930..837ed90c90ce 100644
--- a/pkgs/development/arduino/arduino-core/default.nix
+++ b/pkgs/development/arduino/arduino-core/default.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
 
     # Deliberately break build.xml's download statement in order to cause
     # an error if anything needed is missing from download.nix.
-    #substituteInPlace build/build.xml --replace "get src" "get error"
+    substituteInPlace build/build.xml --replace "get src" "get error"
 
     cd ./arduino-core && ant
     cd ../build && ant
diff --git a/pkgs/development/arduino/arduino-core/downloads.nix b/pkgs/development/arduino/arduino-core/downloads.nix
index 318be6ebb132..f8704c57eee4 100644
--- a/pkgs/development/arduino/arduino-core/downloads.nix
+++ b/pkgs/development/arduino/arduino-core/downloads.nix
@@ -69,7 +69,7 @@
     sha256 = "1dflfrg38f0312nxn6wkkgq1ql4hx3y9kplalix6mkqmzwrdvna4";
   };
   "build/Mouse-1.0.1.zip" = fetchurl {
-    url = "https://github.com/arduino- libraries/Mouse/archive/1.0.1.zip";
+    url = "https://github.com/arduino-libraries/Mouse/archive/1.0.1.zip";
     sha256 = "106jjqxzpf5lrs9akwvamqsblj5w2fb7vd0wafm9ihsikingiypr";
   };
   "build/Keyboard-1.0.2.zip" = fetchurl {
@@ -92,15 +92,20 @@
     url = "https://github.com/adafruit/Adafruit_CircuitPlayground/archive/1.10.4.zip";
     sha256 = "194az5pxxzs0wg4ng7w0zqrdw93qdyv02y0q2yy57dr4kwfrm6nl";
   };
-  "build/libastylej-2.05.1-4.zip" = fetchurl {
-    url = "https://downloads.arduino.cc/libastylej-2.05.1-4.zip";
-    sha256 = "0q307b85xba7izjh344kqby3qahg3f5zy18gg52sjk1lbkl9i39s";
-  };
   "build/liblistSerials-1.4.2.zip" = fetchurl {
     url = "https://downloads.arduino.cc/liblistSerials/liblistSerials-1.4.2.zip";
     sha256 = "1p58b421k92rbgwfgbihy0d04mby7kfssghpmjb4gk9yix09za3m";
   };
+  "build/WiFi101-Updater-ArduinoIDE-Plugin-0.10.10.zip" = fetchurl {
+    url = "https://github.com/arduino-libraries/WiFi101-FirmwareUpdater-Plugin/archive/v0.10.10.zip";
+    sha256 = "1j6xy7ffrapk0brcfknaj72pvmzrf19sks8pm900ad7w897mksmv";
+  };
+   "build/libastylej-2.05.1-4.zip" = fetchurl {
+    url = "https://downloads.arduino.cc/libastylej-2.05.1-4.zip";
+    sha256 = "0q307b85xba7izjh344kqby3qahg3f5zy18gg52sjk1lbkl9i39s";
+  };
 }
+
 // optionalAttrs (system == "x86_64-linux") {
   "build/arduino-builder-linux64-1.4.4.tar.bz2" = fetchurl {
     url = "https://downloads.arduino.cc/tools/arduino-builder-linux64-1.4.4.tar.bz2";
@@ -123,6 +128,7 @@
     sha256 = "06zl8fwphknd0qdx87fcr1003gid1yqsazaj674mm9widqfd84v2";
   };
 }
+
 // optionalAttrs (system == "i686-linux") {
   "build/arduino-builder-linux32-1.4.4.tar.bz2" = fetchurl {
     url = "https://downloads.arduino.cc/tools/arduino-builder-linux32-1.4.4.tar.bz2";
