From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dssd: fix d-bus service installation path
Date: Wed, 23 Dec 2026 17:22:27 +0000
Message-ID: <606546.patch.fe5a7e4e6c3c@nixpkgs.nixlore.dev>
In-Reply-To: <606546@nixpkgs.nixlore.dev>
References: <606546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606546/commits/fe5a7e4e6c3c6d3186b496ce82080c20a6fd3647
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dssd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/dssd/package.nix b/pkgs/by-name/ds/dssd/package.nix
index d310a7d4a1c5..d3d698d513ab 100644
--- a/pkgs/by-name/ds/dssd/package.nix
+++ b/pkgs/by-name/ds/dssd/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     install dssd.service -Dt $out/lib/systemd/user/
-    install org.freedesktop.secrets.service -Dt $out/share/dbus-1/system-services/
+    install org.freedesktop.secrets.service -Dt $out/share/dbus-1/services/
   '';
 
   __structuredAttrs = true;
