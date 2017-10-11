From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snapcast: do not override buildPhase
Date: Wed, 11 Oct 2017 18:03:32 +0000
Message-ID: <30323.patch.106da9ca46cb@nixpkgs.nixlore.dev>
In-Reply-To: <30323@nixpkgs.nixlore.dev>
References: <30323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30323/commits/106da9ca46cba481fd2bdc45e27b68eb327046a2
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/snapcast/client.nix | 8 ++++----
 pkgs/applications/audio/snapcast/server.nix | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/snapcast/client.nix b/pkgs/applications/audio/snapcast/client.nix
index c90f214f5251..c6f50a3f2b4c 100644
--- a/pkgs/applications/audio/snapcast/client.nix
+++ b/pkgs/applications/audio/snapcast/client.nix
@@ -14,14 +14,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ alsaLib alsaUtils libvorbis tremor flac avahi ];
 
-  buildPhase = ''
-    cd client
-    make DESTDIR=$out
-  '';
+  sourceRoot = "client";
+  makeFlags = [ "DESTDIR=$(out)" ];
 
   installPhase = ''
+    runHook preInstall
     install -vD snapclient $out/bin/snapclient
     install -vD snapclient.1 $out/share/man/man1/snapclient.1
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/audio/snapcast/server.nix b/pkgs/applications/audio/snapcast/server.nix
index b87818f21b33..d4e292fbb3aa 100644
--- a/pkgs/applications/audio/snapcast/server.nix
+++ b/pkgs/applications/audio/snapcast/server.nix
@@ -14,14 +14,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ alsaLib alsaUtils libvorbis flac avahi ];
 
-  buildPhase = ''
-    cd server
-    make DESTDIR=$out
-  '';
+  sourceRoot = "server";
+  makeFlags = [ "DESTDIR=$(out)" ];
 
   installPhase = ''
+    runHook preInstall
     install -vD snapserver $out/bin/snapserver
     install -vD snapserver.1 $out/share/man/man1/snapserver.1
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
