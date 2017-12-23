From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashtool: mark as broken
Date: Sat, 23 Dec 2017 23:10:52 +0000
Message-ID: <33020.patch.de0517642dd2@nixpkgs.nixlore.dev>
In-Reply-To: <33020@nixpkgs.nixlore.dev>
References: <33020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33020/commits/de0517642dd29ac2907474cf3b02befdcdae61c8
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sources are no longer obtainable from the URL specified in the
expression and the package has no maintainers.
---
 pkgs/development/mobile/flashtool/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/mobile/flashtool/default.nix b/pkgs/development/mobile/flashtool/default.nix
index 0c1bb5d4d42d..be4fc0f7f545 100644
--- a/pkgs/development/mobile/flashtool/default.nix
+++ b/pkgs/development/mobile/flashtool/default.nix
@@ -59,5 +59,6 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.unfreeRedistributableFirmware;
     platforms = stdenv.lib.platforms.linux;
     hydraPlatforms = stdenv.lib.platforms.none;
+    broken = true;
   };
 }
