From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: Use xcrun to determine the DEPLOYMENT_TARGET
Date: Tue, 23 Sep 2014 16:50:37 +0000
Message-ID: <4235.patch.9c1066336170@nixpkgs.nixlore.dev>
In-Reply-To: <4235@nixpkgs.nixlore.dev>
References: <4235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4235/commits/9c1066336170f93fe5ec4a3b88336d479d50c6f3
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index a496a819a6df..e9ebb97f0848 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -14,7 +14,7 @@ import ../generic rec {
       dontFixLibtool=1
       stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"
       xargsFlags=" "
-      export MACOSX_DEPLOYMENT_TARGET=10.6
+      export MACOSX_DEPLOYMENT_TARGET=$(/usr/bin/xcrun --show-sdk-version 2> /dev/null || true)
       export SDKROOT=$(/usr/bin/xcrun --show-sdk-path 2> /dev/null || true)
       export NIX_CFLAGS_COMPILE+=" --sysroot=/var/empty -idirafter $SDKROOT/usr/include -F$SDKROOT/System/Library/Frameworks -Wno-multichar -Wno-deprecated-declarations"
       export NIX_LDFLAGS_AFTER+=" -L$SDKROOT/usr/lib"
