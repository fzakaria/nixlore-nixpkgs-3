From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] glycin-loaders: Only add dependencies when required
Date: Mon, 21 Dec 2026 04:27:57 +0000
Message-ID: <605335.patch.6a05c4f40e73@nixpkgs.nixlore.dev>
In-Reply-To: <605335@nixpkgs.nixlore.dev>
References: <605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605335/commits/6a05c4f40e73423c6b560df0c7ba1cf9d04f7f7e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid cycles once we add glycin-loaders to gdk-pixbuf build dependencies.
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index f1c4feba809f..517d1ba3509b 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -55,10 +55,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cairo
+  ] ++ lib.optionals (lib.elem "heif" enabledLoaders) [
     libheif
+  ] ++ lib.optionals (lib.elem "svg" enabledLoaders) [
     libxml2 # for librsvg crate
     librsvg
+  ] ++ [
     libseccomp
+  ] ++ lib.optionals (lib.elem "jxl" enabledLoaders) [
     libjxl
   ];
 
