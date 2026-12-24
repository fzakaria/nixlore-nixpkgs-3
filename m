From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osu-lazer-bin: 2026.1215.0 -> 2026.1223.1
Date: Thu, 24 Dec 2026 05:36:09 +0000
Message-ID: <606783.patch.107df0893207@nixpkgs.nixlore.dev>
In-Reply-To: <606783@nixpkgs.nixlore.dev>
References: <606783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606783/commits/107df0893207cb0431fa692b511d985eacfbe6ac
X-GitHub-Login: cubewhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index af7d2815a39e..7959990fd34b 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -10,18 +10,18 @@
 
 let
   pname = "osu-lazer-bin";
-  version = "2026.1215.0";
+  version = "2026.1223.1";
 
   src =
     {
       aarch64-darwin = fetchzip {
         url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.app.Apple.Silicon.zip";
-        hash = "sha256-TtK4/rflbob5nz9mLdIBn/y/5A8fdF9U9QtstBVEcQU=";
+        hash = "sha256-FNOcau9sXBQqtwqSkr8ytMuUL5J5b4aSSlSpfcqtuT4=";
         stripRoot = false;
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.AppImage";
-        hash = "sha256-I3i85Hi2kJf+fJ/dDJZRpQlFUo9x/kn1ePMfWfnmp40=";
+        hash = "sha256-uDmFdTLuzgD3TICGO4f8knu4GDEsbgyJ2XXeD4PomT0=";
       };
     }
     .${stdenvNoCC.system} or (throw "osu-lazer-bin: ${stdenvNoCC.system} is unsupported.");
