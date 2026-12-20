From: "Muhammad Talal Anwar" <noreply@talal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ia-writer-mono: install static variant alongside variable
Date: Sun, 20 Dec 2026 21:18:53 +0000
Message-ID: <605220.patch.ef5f9efa585f@nixpkgs.nixlore.dev>
In-Reply-To: <605220@nixpkgs.nixlore.dev>
References: <605220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605220/commits/ef5f9efa585fc62570e545e2b19284eb68453947
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/ia-writer-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ia/ia-writer-mono/package.nix b/pkgs/by-name/ia/ia-writer-mono/package.nix
index 0239d3170c0c..e30b2a128293 100644
--- a/pkgs/by-name/ia/ia-writer-mono/package.nix
+++ b/pkgs/by-name/ia/ia-writer-mono/package.nix
@@ -18,8 +18,8 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/truetype
-    cp iA\ Writer\ Mono/Variable/*.ttf $out/share/fonts/truetype
+    install -Dm644 "iA Writer Mono/Static/"*.ttf -t $out/share/fonts/truetype
+    install -Dm644 "iA Writer Mono/Variable/"*.ttf -t $out/share/fonts/truetype
 
     runHook postInstall
   '';
