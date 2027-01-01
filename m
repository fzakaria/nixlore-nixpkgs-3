From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: fix local network permissions on darwin
Date: Fri, 01 Jan 2027 13:29:41 +0000
Message-ID: <610152.patch.8902f04c4109@nixpkgs.nixlore.dev>
In-Reply-To: <610152@nixpkgs.nixlore.dev>
References: <610152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610152/commits/8902f04c4109f0602ccd42592a0b8f6369424c56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4bf5dd3812cd7883941a52ac03dfa1cb3171feb)
---
 pkgs/by-name/su/supersonic/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index f357dbb16923..35054153d958 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -69,6 +69,14 @@ buildGoModule (finalAttrs: {
     done
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    appDir="$out/Applications/Supersonic.app/Contents"
+    substituteInPlace "$appDir/Info.plist" \
+      --replace-fail '</dict>' '  <key>NSLocalNetworkUsageDescription</key>
+      <string>Supersonic can access music servers on your local network.</string>
+    </dict>'
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.meta.mainProgram;
