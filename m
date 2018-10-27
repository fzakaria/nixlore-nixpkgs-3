From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: fix darwin build
Date: Sat, 27 Oct 2018 09:29:10 +0000
Message-ID: <49226.patch.f9f8cfc0c567@nixpkgs.nixlore.dev>
In-Reply-To: <49226@nixpkgs.nixlore.dev>
References: <49226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49226/commits/f9f8cfc0c567e5cf44a3b332ebf7c170839126dd
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    nix.cpp:2357:26: error: no member named 'CFURLCreateFromFSRef' in the global namespace
      CFURLRef newURLRef = ::CFURLCreateFromFSRef(kCFAllocatorDefault, aFSRef);
                           ~~^
    /private/tmp/nix-build-firefox-unwrapped-62.0.3.drv-0/firefox-62.0.3/xpcom/io/nsLocalFileUnix.cpp:2393:11: error: no member named 'CFURLGetFSRef' in the global namespace
        if (::CFURLGetFSRef(url, aResult)) {
            ~~^
    2 errors generated.
---
 .../networking/browsers/firefox/common.nix         | 14 ++++++++++----
 pkgs/top-level/all-packages.nix                    |  2 +-
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 4ce255319131..1d64fcfcb70a 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -42,7 +42,7 @@
 
 # macOS dependencies
 , xcbuild, CoreMedia, ExceptionHandling, Kerberos, AVFoundation, MediaToolbox
-, CoreLocation, Foundation, AddressBook, libobjc, cups, rsync
+, CoreLocation, Foundation, AddressBook, cf-private, libobjc, cups, rsync
 
 ## other
 
@@ -103,9 +103,15 @@ stdenv.mkDerivation rec {
   ++ lib.optional  pulseaudioSupport libpulseaudio # only headers are needed
   ++ lib.optional  gtk3Support gtk3
   ++ lib.optional  gssSupport kerberos
-  ++ lib.optionals stdenv.isDarwin [ CoreMedia ExceptionHandling Kerberos
-                                     AVFoundation MediaToolbox CoreLocation
-                                     Foundation libobjc AddressBook cups ];
+  ++ lib.optionals stdenv.isDarwin [
+    CoreMedia ExceptionHandling Kerberos
+    AVFoundation MediaToolbox CoreLocation
+    Foundation AddressBook libobjc cups
+
+    # Needed for CFURLGetFSRef, etc. which have deen deprecated
+    # since 10.9 and are not part of swift-corelibs CoreFoundation.
+    cf-private
+  ];
 
   NIX_CFLAGS_COMPILE = [
     "-I${glib.dev}/include/gio-unix-2.0"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef266154c076..33af7a2f9e2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16874,7 +16874,7 @@ with pkgs;
       inherit (darwin.apple_sdk.frameworks) CoreMedia ExceptionHandling
                                             Kerberos AVFoundation MediaToolbox
                                             CoreLocation Foundation AddressBook;
-      inherit (darwin) libobjc;
+      inherit (darwin) cf-private libobjc;
     };
   });
 
