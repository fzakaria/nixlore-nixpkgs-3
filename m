From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] lovr: install desktop entry
Date: Sat, 19 Dec 2026 14:19:45 +0000
Message-ID: <604678.patch.10675629e39b@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/10675629e39b0291efced6284643513412827884
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/lo/lovr/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
index bd872d02acac..48c1ff549a01 100644
--- a/pkgs/by-name/lo/lovr/package.nix
+++ b/pkgs/by-name/lo/lovr/package.nix
@@ -130,6 +130,14 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
 
   dontUseCmakeInstall = true;
 
+  postInstall = ''
+    install -Dm644 ../etc/lovr.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/lovr.desktop \
+      --replace-fail "Exec=AppRun" "Exec=lovr" \
+      --replace-fail "Icon=logo" "Icon=lovr"
+    install -Dm644 ../etc/logo.svg $out/share/icons/hicolor/scalable/apps/lovr.svg
+  '';
+
   meta = {
     description = "An open source framework for rapidly building immersive 3D experiences";
     homepage = "https://lovr.org";
