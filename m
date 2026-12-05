From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/68] rPackages.optedr: fix build
Date: Sat, 05 Dec 2026 20:29:05 +0000
Message-ID: <598093.patch.fc037852e426@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/fc037852e426c3b65e141a25b0cbbd5a33953281
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202905.McfOb2W0DopkgqFrvHBbOM7rwe8v8VONZP4spfLGVRI@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 28c30ae28adc..3d4dffddea6d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3030,6 +3030,12 @@ let
       '';
     });
 
+    optedr = old.optedr.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     pak = old.pak.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs src/library/*/configure
