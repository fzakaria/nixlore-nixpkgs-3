From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rambox, franz: support i386-linux
Date: Mon, 03 Oct 2016 13:41:38 +0000
Message-ID: <19197.patch.4e449d0159d9@nixpkgs.nixlore.dev>
In-Reply-To: <19197@nixpkgs.nixlore.dev>
References: <19197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19197/commits/4e449d0159d95213380bc8b38859314aa09447fe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/franz/default.nix    | 10 +++++++---
 .../networking/instant-messengers/rambox/default.nix   | 10 +++++++---
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
index 1a69e530dd42..3686862527e5 100644
--- a/pkgs/applications/networking/instant-messengers/franz/default.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/default.nix
@@ -3,11 +3,15 @@
 , gnome2, dbus, nss, nspr, alsaLib, cups, expat, udev, libnotify }:
 
 stdenv.mkDerivation rec {
+  bits = if stdenv.system == "x86_64-linux" then "x64"
+         else "ia32";
   version = "4.0.4";
   name = "franz-${version}";
   src = fetchurl {
-    url = "https://github.com/meetfranz/franz-app/releases/download/4.0.4/Franz-linux-x64-${version}.tgz";
-    sha256 = "0ssym0jfrig474g6j67g1jfybjkxnyhbqqjvrs8z6ihwlyd3rrk5";
+    url = "https://github.com/meetfranz/franz-app/releases/download/4.0.4/Franz-linux-${bits}-${version}.tgz";
+    sha256 = if bits == "x64" then
+      "0ssym0jfrig474g6j67g1jfybjkxnyhbqqjvrs8z6ihwlyd3rrk5" else
+      "16l9jma2hiwzl9l41yhrwribcgmxca271rq0cfbbm9701mmmciyy";
   };
 
   phases = [ "unpackPhase" "installPhase" ];
@@ -39,7 +43,7 @@ stdenv.mkDerivation rec {
     homepage = http://meetfranz.com;
     license = licenses.free;
     maintainers = [ stdenv.lib.maintainers.gnidorah ];
-    platforms = ["x86_64-linux"];
+    platforms = ["i686-linux" "x86_64-linux"];
     hydraPlatforms = [];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
index 028ec5249741..802c814dbac6 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/default.nix
@@ -3,11 +3,15 @@
 , gnome2, dbus, nss, nspr, alsaLib, cups, expat, udev, libnotify }:
 
 stdenv.mkDerivation rec {
+  bits = if stdenv.system == "x86_64-linux" then "x64"
+         else "ia32";
   version = "0.4.4";
   name = "rambox-${version}";
   src = fetchurl {
-    url = "https://github.com/saenzramiro/rambox/releases/download/${version}/Rambox-${version}-x64.tar.gz";
-    sha256 = "05xwabwij7fyifrypahcplymz46k01rzrwgp5gn79hh023w259i0";
+    url = "https://github.com/saenzramiro/rambox/releases/download/${version}/Rambox-${version}-${bits}.tar.gz";
+    sha256 = if bits == "x64" then
+      "05xwabwij7fyifrypahcplymz46k01rzrwgp5gn79hh023w259i0" else
+      "16j17rc8mld96mq1rxnwmxwfa2q5b44s40c56mwh34plqyn546l2";
   };
 
   phases = [ "unpackPhase" "installPhase" ];
@@ -35,7 +39,7 @@ stdenv.mkDerivation rec {
     homepage = http://rambox.pro;
     license = licenses.mit;
     maintainers = [ stdenv.lib.maintainers.gnidorah ];
-    platforms = ["x86_64-linux"];
+    platforms = ["i686-linux" "x86_64-linux"];
     hydraPlatforms = [];
   };
 }
