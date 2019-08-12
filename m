From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] seadrive-daemon: replace unnecessary cp with mv
Date: Mon, 12 Aug 2019 20:14:28 +0000
Message-ID: <66540.patch.866a80e01fc5@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/866a80e01fc52428cba9ce645315a5caf4fe2b64
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In installPhase of seadrive-daemon libs
No need for duplicate files
---
 .../networking/seadrive-daemon/lib/deblibcurl/default.nix       | 2 +-
 .../networking/seadrive-daemon/lib/deblibldap/default.nix       | 2 +-
 .../networking/seadrive-daemon/lib/deblibsasl/default.nix       | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
index 3cce92258180..0232e063b7e3 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
@@ -49,7 +49,7 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir --parent $out
     mv * $out/
-    cp $out/lib/x86_64-linux-gnu/* $out/lib/
+    mv $out/lib/x86_64-linux-gnu/* $out/lib/
   '';
 
   meta = {
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
index ece26548d40b..4931a92717bd 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
@@ -35,7 +35,7 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir --parent $out
     mv * $out/
-    cp $out/lib/x86_64-linux-gnu/* $out/lib/
+    mv $out/lib/x86_64-linux-gnu/* $out/lib/
   '';
 
   meta = {
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
index 7c8dc35a875b..84cab9726735 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir --parent $out
     mv * $out/
-    cp $out/lib/x86_64-linux-gnu/* $out/lib/
+    mv $out/lib/x86_64-linux-gnu/* $out/lib/
   '';
 
   meta = {
