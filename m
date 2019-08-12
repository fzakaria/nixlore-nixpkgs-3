From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] seadrive-daemon: include libevent_2_0 dependency
Date: Mon, 12 Aug 2019 20:14:29 +0000
Message-ID: <66540.patch.dab4d9abb9e7@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/dab4d9abb9e718a093de612a5c86cc5c1b4d5a28
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of pulling from github
To avoid an additional network operation and to avoid relying on a very
specific git commit
---
 .../networking/seadrive-daemon/default.nix    |  5 +-
 .../lib/libevent_2_0/default.nix              | 59 +++++++++++++++++++
 2 files changed, 60 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index 407d02a28587..d2fcb0ee834c 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -13,10 +13,7 @@
 let
   deblibcurl = callPackage ./lib/deblibcurl {};
   deblibssl = callPackage ./lib/deblibssl {};
-  libevent_2_0 = callPackage (fetchurl {
-    url = "https://github.com/NixOS/nixpkgs/raw/3be19de8e4eba036d1c6ae81295beee1871a7fef~1/pkgs/development/libraries/libevent/default.nix";
-    sha256 = "07x7i3bsm8xngap2baivbza0fnj3jalmfq57avymzfyqy17sb2j4";
-  }) {};
+  libevent_2_0 = callPackage ./lib/libevent_2_0 {};
 in stdenv.mkDerivation rec {
   version = "1.0.6";
   pname = "seadrive-daemon";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix
new file mode 100644
index 000000000000..d2ba84bb5dd9
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchurl, openssl, findutils }:
+
+let version = "2.0.22"; in
+stdenv.mkDerivation {
+  name = "libevent-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/libevent/libevent/releases/download/release-${version}-stable/libevent-${version}-stable.tar.gz";
+    sha256 = "18qz9qfwrkakmazdlwxvjmw8p76g70n3faikwvdwznns1agw9hki";
+  };
+
+  prePatch = let
+      # https://lwn.net/Vulnerabilities/714581/
+      debian = fetchurl {
+        url = "http://http.debian.net/debian/pool/main/libe/libevent/"
+            + "libevent_2.0.21-stable-3.debian.tar.xz";
+        sha256 = "0b2syswiq3cvfbdvi4lbca15c31lilxnahax4a4b4qxi5fcab7h5";
+      };
+    in ''
+      tar xf '${debian}'
+      patches="$patches $(cat debian/patches/series | grep -v '^$\|^#' \
+                          | grep -v '^20d6d445.patch' \
+                          | grep -v '^dh-autoreconf' | sed 's|^|debian/patches/|')"
+    '';
+
+  # libevent_openssl is moved into its own output, so that openssl isn't present
+  # in the default closure.
+  outputs = [ "out" "dev" "openssl" ];
+  outputBin = "dev";
+  propagatedBuildOutputs = [ "out" "openssl" ];
+
+  buildInputs = [ openssl ] ++ stdenv.lib.optional stdenv.isCygwin findutils;
+
+  postInstall = ''
+    moveToOutput "lib/libevent_openssl*" "$openssl"
+    substituteInPlace "$dev/lib/pkgconfig/libevent_openssl.pc" \
+      --replace "$out" "$openssl"
+    sed "/^libdir=/s|$out|$openssl|" -i "$openssl"/lib/libevent_openssl.la
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Event notification library";
+    longDescription = ''
+      The libevent API provides a mechanism to execute a callback function
+      when a specific event occurs on a file descriptor or after a timeout
+      has been reached.  Furthermore, libevent also support callbacks due
+      to signals or regular timeouts.
+
+      libevent is meant to replace the event loop found in event driven
+      network servers.  An application just needs to call event_dispatch()
+      and then add or remove events dynamically without having to change
+      the event loop.
+    '';
+    homepage = http://libevent.org/;
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ wkennington ];
+  };
+}
