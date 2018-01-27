From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrho: Fix build on non x86_64 platforms
Date: Sat, 27 Jan 2018 04:16:12 +0000
Message-ID: <34316.patch.99fbbaa385cd@nixpkgs.nixlore.dev>
In-Reply-To: <34316@nixpkgs.nixlore.dev>
References: <34316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34316/commits/99fbbaa385cd7c2678043bbb96be1a885fe47574
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/distrho/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
index a6a7ad22fa1a..f4bfac25f241 100644
--- a/pkgs/applications/audio/distrho/default.nix
+++ b/pkgs/applications/audio/distrho/default.nix
@@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
     xorg.libXinerama xorg.libXrender ladspa-sdk
   ];
 
-  buildPhase = ''
+  buildPhase = with stdenv; ''
+    # Remove x86_64 specific optimisations
+    ${if system != "x86_64-linux" then "export LINUX_EMBED=1" else ""}
+
     sh ./scripts/premake-update.sh linux
     make lv2
   '';
