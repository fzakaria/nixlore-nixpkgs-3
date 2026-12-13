From: "Jinyeong Maeng" <maeng@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pianoteq: copy LV2 binaries to /lib/lv2
Date: Sun, 13 Dec 2026 17:57:26 +0000
Message-ID: <601952.patch.d718163cc284@nixpkgs.nixlore.dev>
In-Reply-To: <601952@nixpkgs.nixlore.dev>
References: <601952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601952/commits/d718163cc284cba883057b8d4a4954a6c415cdef
X-GitHub-Login: maeng22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213175726.t4CEkPnnXdPYi5YoBKnIeYGoKgT6XZ4ZGYOZc4loRHQ@z>

pianoteq: enforce treefmt
---
 pkgs/applications/audio/pianoteq/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index ff3d99459048..69db3f9d4300 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -92,7 +92,11 @@ let
 
       installPhase = ''
         runHook preInstall
+        mkdir -p $out/lib/lv2
         mkdir -p $out/bin
+        cp -r -t $out/lib/lv2 ${
+          builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*.lv2") archdirs)
+        }
         mv -t $out/bin ${builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*") archdirs)}
         install -Dm644 ${./pianoteq.svg} $out/share/icons/hicolor/scalable/apps/pianoteq.svg
         for size in 16 22 32 48 64 128 256; do
