From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] shadps4: install desktop entry
Date: Sat, 19 Dec 2026 14:19:50 +0000
Message-ID: <604678.patch.9f027fd8ff46@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/9f027fd8ff466cbd6007ae9929149aebe3b14cd5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/sh/shadps4/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index fdbb10801607..9778891066ee 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -201,6 +201,9 @@ clangStdenv.mkDerivation (finalAttrs: {
   dontStrip = true;
 
   postInstall = ''
+    install -Dm644 ../src/dist/net.shadps4.shadPS4.desktop -t $out/share/applications
+    install -Dm644 ../src/dist/net.shadps4.shadPS4.svg -t $out/share/icons/hicolor/scalable/apps
+
     wrapProgram $out/bin/shadps4 \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
