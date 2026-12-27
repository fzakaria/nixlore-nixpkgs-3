From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] beekeeper-studio: set meta.mainDarwinApp
Date: Sun, 27 Dec 2026 22:14:41 +0000
Message-ID: <608241.patch.968f0cfc67d9@nixpkgs.nixlore.dev>
In-Reply-To: <608241@nixpkgs.nixlore.dev>
References: <608241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608241/commits/968f0cfc67d9523591fb036a98a08e5ec7ebc23a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/be/beekeeper-studio/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 4a2e80bfb406..6b145abd1759 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -118,11 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p "$out/Applications" "$out/bin"
-    cp -R . "$out/Applications/Beekeeper Studio.app"
+    cp -R . "$out/Applications/${finalAttrs.meta.mainDarwinApp}"
     # Create a launcher script to run from the command line
     cat > "$out/bin/beekeeper-studio" << EOF
     #!${runtimeShell}
-    open -na "$out/Applications/Beekeeper Studio.app" --args "\$@"
+    open -na "$out/Applications/${finalAttrs.meta.mainDarwinApp}" --args "\$@"
     EOF
     chmod +x "$out/bin/beekeeper-studio"
   ''
@@ -147,6 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "beekeeper-studio";
+    mainDarwinApp = "Beekeeper Studio.app";
     maintainers = with lib.maintainers; [
       milogert
       alexnortung
