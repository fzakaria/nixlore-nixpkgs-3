From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffms: symlink vapoursynth plugin
Date: Tue, 25 Jun 2019 23:14:28 +0000
Message-ID: <63793.patch.ad0a5a7f5e93@nixpkgs.nixlore.dev>
In-Reply-To: <63793@nixpkgs.nixlore.dev>
References: <63793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63793/commits/ad0a5a7f5e934b3b5944cd48f8703584f35a56f9
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffms/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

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
