From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emby: add sqlite to wrapper
Date: Tue, 02 Oct 2018 10:17:41 +0000
Message-ID: <47659.patch.f7a2e2025f01@nixpkgs.nixlore.dev>
In-Reply-To: <47659@nixpkgs.nixlore.dev>
References: <47659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659/commits/f7a2e2025f0194389e5a77ff15149c72a6262cac
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/emby/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
index ab2d5fa08c27..61f4ab721309 100644
--- a/pkgs/servers/emby/default.nix
+++ b/pkgs/servers/emby/default.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation rec {
     cp -r * "$out/usr/lib/emby-server"
 
     makeWrapper "${dotnet-sdk}/bin/dotnet" $out/bin/emby \
+      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [
+        sqlite
+      ]}" \
       --add-flags "$out/usr/lib/emby-server/EmbyServer.dll -programdata /var/lib/emby/ProgramData-Server -ffmpeg ${ffmpeg}/bin/ffmpeg -ffprobe ${ffmpeg}/bin/ffprobe"
   '';
 
