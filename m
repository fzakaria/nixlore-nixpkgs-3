From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.41.3 -> 2.43.1
Date: Fri, 01 Jan 2027 12:37:52 +0000
Message-ID: <610134.patch.1eaf36c15b7a@nixpkgs.nixlore.dev>
In-Reply-To: <610134@nixpkgs.nixlore.dev>
References: <610134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610134/commits/1eaf36c15b7a813654cb57fea8a270fe3a777bbb
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed the Linux main binary from `antigravity` to `antigravity-app` (macOS still uses `Antigravity.app/Contents/MacOS/Antigravity`), so update `postFixup` to wrap `$out/share/antigravity/antigravity-app`.
---
 pkgs/by-name/an/antigravity-hub/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index 611e7b4e28ab..03eda1a79d4f 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-+AeRJYS1Sz8HV8mybjBb0zjNPHHuKfNBReMkQa4LLN0=";
+      hash = "sha256-Ku1ZvFvoxQ32s7dQC6ebhz3M132AhgbofOVPGXHM5Eo=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-/B8nEBSfzh9Sw8amBBdVOdcSVLCIl20v+3CLhYktkrE=";
+      hash = "sha256-eKc2d2F0IJxHzAALUk4K32m/PrV3F4YwpYrc/BcL0xE=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-PSm+xxyy5/plhs4WUYf1HSE+DvYBE51P+mbLC6vwMko=";
+      hash = "sha256-GwtFKR9wz7gn5NJEfsiLRNScUqng4gr5UI6i7aMp52U=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.41.3";
+  version = "2.43.1";
 
   src =
     let
@@ -176,14 +176,14 @@ stdenv.mkDerivation (finalAttrs: {
   # wrapGAppsHook3 provides makeBinaryWrapper, which cannot expand the shell
   # variables in --add-flags, hence makeShellWrapper.
   postFixup = ''
-    makeShellWrapper $out/share/antigravity/antigravity $out/bin/antigravity \
+    makeShellWrapper $out/share/antigravity/antigravity-app $out/bin/antigravity \
       "''${gappsWrapperArgs[@]}" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
   '';
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "4519145484713984";
+    buildId = "4643048328658944";
     updateScript = ./update.sh;
   };
 
