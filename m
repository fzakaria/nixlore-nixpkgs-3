From: "Johannes Frankenau" <johannes@frankenau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper: 5.93 -> 5.94
Date: Sat, 04 Aug 2018 07:23:51 +0000
Message-ID: <44445.patch.1a76c8c68c3a@nixpkgs.nixlore.dev>
In-Reply-To: <44445@nixpkgs.nixlore.dev>
References: <44445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44445/commits/1a76c8c68c3a0d0ba9afda24a47db97d384e574a
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/reaper/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index 6d6b228eeadd..28aaf8a5354f 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -31,11 +31,11 @@ let
 
 in stdenv.mkDerivation rec {
   name = "reaper-${version}";
-  version = "5.93";
+  version = "5.94";
 
   src = fetchurl {
     url = "https://www.reaper.fm/files/${stdenv.lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_x86_64.tar.xz";
-    sha256 = "17ciysyqp4by0yy08avk7z16inrmfwrmzh5l1r6fdni0y4ax65iq";
+    sha256 = "16g5q12wh1cfbl9wq03vb7vpsd870k7i7883z0wn492x7y9syz8z";
   };
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
@@ -63,11 +63,11 @@ in stdenv.mkDerivation rec {
 
     cp ${libSwell.out} $out/opt/REAPER/libSwell.so
 
-    wrapProgram $out/opt/REAPER/reaper5 \
+    wrapProgram $out/opt/REAPER/reaper \
       --prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib
 
     mkdir $out/bin
-    ln -s $out/opt/REAPER/reaper5 $out/bin/
+    ln -s $out/opt/REAPER/reaper $out/bin/
     ln -s $out/opt/REAPER/reamote-server $out/bin/
   '';
 
