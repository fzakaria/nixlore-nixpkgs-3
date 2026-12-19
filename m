From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] hasciicam: install desktop entry
Date: Sat, 19 Dec 2026 14:19:41 +0000
Message-ID: <604678.patch.e7af7bcc0e71@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/e7af7bcc0e71a1f1efcd25771fcc2f7e5e195f6e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ha/hasciicam/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/hasciicam/package.nix b/pkgs/by-name/ha/hasciicam/package.nix
index 1c5a71a391d2..87381f524c2e 100644
--- a/pkgs/by-name/ha/hasciicam/package.nix
+++ b/pkgs/by-name/ha/hasciicam/package.nix
@@ -49,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = enableTests;
 
+  postInstall = lib.optionalString (enableSDL || enableX11) ''
+    install -Dm644 ../share/hasciicam.desktop -t $out/share/applications
+    install -Dm644 ../share/hasciicam.png -t $out/share/icons/hicolor/64x64/apps
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
