From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] phosh: add libglycin to nativeBuildInputs
Date: Mon, 14 Dec 2026 21:29:02 +0000
Message-ID: <602501.patch.168dd5bef832@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/168dd5bef83215c705bcceed611a7fdc2b732780
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes JPEG XL wallpapers not working:
```
phosh[1895]: '/run/current-system/sw/share/backgrounds/gnome/blendpills-d.jxl' not found in cache
phosh[1895]: Failed to load background image: Unrecognized image file format
```

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 4c1c8d8caac5..0a91260fdeb4 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -21,6 +21,7 @@
   gtk4,
   lib,
   libadwaita,
+  libglycin,
   libgudev,
   libhandy,
   libsecret,
@@ -85,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     docutils
     gi-docgen
     libadwaita
+    libglycin
     meson
     ninja
     pkg-config
