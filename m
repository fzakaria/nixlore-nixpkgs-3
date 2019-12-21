From: "drakonis" <drakonis@nix>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzdoom: include missing soundfont files
Date: Sat, 21 Dec 2019 22:15:45 +0000
Message-ID: <76154.patch.9cef3d6b3ca8@nixpkgs.nixlore.dev>
In-Reply-To: <76154@nixpkgs.nixlore.dev>
References: <76154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76154/commits/9cef3d6b3ca84c14f6e635fb705f97ffecb0c156
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gzdoom/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 34819f90f526..288d3369dfb7 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -35,6 +35,12 @@ stdenv.mkDerivation rec {
     for i in *.pk3; do
       install -Dm644 "$i" "$out/lib/gzdoom/$i"
     done
+    for i in fm_banks/*; do
+      install -Dm644 "$i" "$out/lib/gzdoom/$i"
+    done
+    for i in soundfonts/*; do
+      install -Dm644 "$i" "$out/lib/gzdoom/$i"
+    done
     mkdir $out/bin
     makeWrapper $out/lib/gzdoom/gzdoom $out/bin/gzdoom
   '';
