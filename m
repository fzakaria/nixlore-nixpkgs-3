From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: fix local network permissions on darwin
Date: Wed, 30 Dec 2026 12:03:46 +0000
Message-ID: <609404.patch.c26c964d7927@nixpkgs.nixlore.dev>
In-Reply-To: <609404@nixpkgs.nixlore.dev>
References: <609404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609404/commits/c26c964d7927e2a8aa184fa36180cc4234965b1e
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supersonic/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index f357dbb16923..ec25993023bc 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -69,6 +69,14 @@ buildGoModule (finalAttrs: {
     done
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      appDir="$out/Applications/Supersonic.app/Contents"
+      substituteInPlace "$appDir/Info.plist" \
+        --replace-fail '</dict>' '  <key>NSLocalNetworkUsageDescription</key>
+        <string>Supersonic can access music servers on your local network.</string>
+      </dict>'
+    '';
+
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.meta.mainProgram;
