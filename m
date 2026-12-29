From: "Henryk Paluch" <hpaluch@seznam.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix lint: NPV-166
Date: Tue, 29 Dec 2026 09:59:48 +0000
Message-ID: <608866.patch.eef2c5aed947@nixpkgs.nixlore.dev>
In-Reply-To: <608866@nixpkgs.nixlore.dev>
References: <608866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608866/commits/eef2c5aed947a52dbc09c0678733136d3ea6d787
X-GitHub-Login: hpaluch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix b/pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix
index 912c1a03ad67..dc545d010b77 100644
--- a/pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-diskperf-plugin/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-UtZI4fuDMPSJLVWMGqa0i2sxvgtlhz8OwLJ+12zejVs=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
