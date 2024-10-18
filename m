From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wine: Fix static Musl build (though the output still isn't static)
Date: Fri, 18 Oct 2024 12:21:18 +0000
Message-ID: <349524.patch.d0e511d211f2@nixpkgs.nixlore.dev>
In-Reply-To: <349524@nixpkgs.nixlore.dev>
References: <349524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349524/commits/d0e511d211f2f671a5266158956400f404a5be6d
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index ea6a91f4744e..443f74b2b696 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -287,6 +287,7 @@ stdenv.mkDerivation (
     configureFlags =
       prevConfigFlags
       ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--with-wine-tools=${lib.getOutput "tools" pkgsBuildHost.wine64Packages.minimal}"
+      ++ lib.optional stdenv.hostPlatform.isStatic "--without-freetype" # no idea why, but it was failing with "checking for -lfreetype... <...>-musl-1.2.6-bin/bin/ldd: conftest: Not a valid dynamic program"
       ++ lib.optionals waylandSupport [ "--with-wayland" ]
       ++ lib.optionals vulkanSupport [ "--with-vulkan" ]
       ++ lib.optionals ((stdenv.hostPlatform.isDarwin && !xineramaSupport) || !x11Support) [
