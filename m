From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] vapoursynthPlugins.ffms2: init as alias
Date: Tue, 14 May 2019 23:19:57 +0000
Message-ID: <61524.patch.abf778862434@nixpkgs.nixlore.dev>
In-Reply-To: <61524@nixpkgs.nixlore.dev>
References: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524/commits/abf778862434c8999462842248f17d2e2ffb06b4
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffms/default.nix                | 7 +++++++
 pkgs/development/libraries/vapoursynth/plugins/default.nix | 3 +++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/ffms/default.nix b/pkgs/development/libraries/ffms/default.nix
index 8a5a9705cb22..1ad861fc63d8 100644
--- a/pkgs/development/libraries/ffms/default.nix
+++ b/pkgs/development/libraries/ffms/default.nix
@@ -16,6 +16,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ zlib ffmpeg ];
 
+  # ffms includes a built-in vapoursynth plugin, see:
+  # https://github.com/FFMS/ffms2#avisynth-and-vapoursynth-plugin
+  postInstall = ''
+    mkdir $out/lib/vapoursynth
+    ln -s $out/lib/libffms2.so $out/lib/vapoursynth/libffms2.so
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://github.com/FFMS/ffms2/;
     description = "Libav/ffmpeg based source library for easy frame accurate access";
diff --git a/pkgs/development/libraries/vapoursynth/plugins/default.nix b/pkgs/development/libraries/vapoursynth/plugins/default.nix
index 7207ef4f4eab..405a98e59f94 100644
--- a/pkgs/development/libraries/vapoursynth/plugins/default.nix
+++ b/pkgs/development/libraries/vapoursynth/plugins/default.nix
@@ -1,5 +1,8 @@
 { pkgs }:
 
 {
+  # why ffms2? it's the real name of the library and how it's referred to in vapoursynth
+  ffms2 = pkgs.ffms;
+
   mvtools = pkgs.callPackage ./mvtools { };
 }
