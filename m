From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add lib/system to linker path for darwin.
Date: Thu, 14 Aug 2014 15:48:47 +0000
Message-ID: <3592.patch.e8dee0a6eaee@nixpkgs.nixlore.dev>
In-Reply-To: <3592@nixpkgs.nixlore.dev>
References: <3592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3592/commits/e8dee0a6eaee5245ce11778ec6da4c153c765575
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index a496a819a6df..102885dccb2d 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -17,7 +17,7 @@ import ../generic rec {
       export MACOSX_DEPLOYMENT_TARGET=10.6
       export SDKROOT=$(/usr/bin/xcrun --show-sdk-path 2> /dev/null || true)
       export NIX_CFLAGS_COMPILE+=" --sysroot=/var/empty -idirafter $SDKROOT/usr/include -F$SDKROOT/System/Library/Frameworks -Wno-multichar -Wno-deprecated-declarations"
-      export NIX_LDFLAGS_AFTER+=" -L$SDKROOT/usr/lib"
+      export NIX_LDFLAGS_AFTER+=" -L$SDKROOT/usr/lib -L$SDKROOT/usr/lib/system"
     '' else "");
 
   initialPath = (import ../common-path.nix) {pkgs = pkgs;};
