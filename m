From: "Jinyeong Maeng" <maeng@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pianoteq: symlink .lv2 directory instead of copying
Date: Sun, 13 Dec 2026 17:57:27 +0000
Message-ID: <601952.patch.154217a017ad@nixpkgs.nixlore.dev>
In-Reply-To: <601952@nixpkgs.nixlore.dev>
References: <601952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601952/commits/154217a017adcf88d098a4aaa06bb17890ad7286
X-GitHub-Login: maeng22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pianoteq/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index 69db3f9d4300..bd0de315e559 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -92,12 +92,10 @@ let
 
       installPhase = ''
         runHook preInstall
-        mkdir -p $out/lib/lv2
         mkdir -p $out/bin
-        cp -r -t $out/lib/lv2 ${
-          builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*.lv2") archdirs)
-        }
         mv -t $out/bin ${builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*") archdirs)}
+        mkdir -p $out/lib/lv2
+        ln -s -t $out/lib/lv2 "$out/bin/${mainProgram}.lv2"
         install -Dm644 ${./pianoteq.svg} $out/share/icons/hicolor/scalable/apps/pianoteq.svg
         for size in 16 22 32 48 64 128 256; do
           dir=$out/share/icons/hicolor/"$size"x"$size"/apps
