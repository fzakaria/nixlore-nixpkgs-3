From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/orca-ide: version and hash updates
Date: Sat, 21 Nov 2026 20:05:06 +0000
Message-ID: <591444.patch.539fbe728ba8@nixpkgs.nixlore.dev>
In-Reply-To: <591444@nixpkgs.nixlore.dev>
References: <591444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591444/commits/539fbe728ba80ce3c3c0bbb04a458c4e87828dbf
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121200506.BR5G6RvfPZjvEsUCgc6Vc-UcJ0NQYFG80qWuYntcCSE@z>

---
 pkgs/by-name/or/orca-ide/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix
index ad9c23a42608..6b0f36287a5e 100644
--- a/pkgs/by-name/or/orca-ide/package.nix
+++ b/pkgs/by-name/or/orca-ide/package.nix
@@ -7,18 +7,18 @@
 
 let
   pname = "orca-ide";
-  version = "1.4.264";
+  version = "1.4.314";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux.AppImage";
-        hash = "sha256-MRcPrNvTGreybWh2DkggxmIbmC87LUjjC5I63L8TxQo=";
+        hash = "sha256-nGJ890IZGFIBM7E7N7eFkHGBDogO/o1tK88+wYzmv68=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux-arm64.AppImage";
-        hash = "";
+        hash = "sha256-7c08Tu/dphoWxSv13UnnPfWMo55Hg05gybluJi80fwk=";
       }
     else
       throw "Unsupported system: ${stdenv.hostPlatform.system}";
@@ -50,4 +50,4 @@ appimageTools.wrapType2 {
     ];
     mainProgram = pname;
   };
-}
+}
\ No newline at end of file
