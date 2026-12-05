From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/68] rPackages.walkability: fix build
Date: Sat, 05 Dec 2026 20:28:50 +0000
Message-ID: <598093.patch.d425988e4f3b@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/d425988e4f3b9078214d8c4d9a60c2d843038c03
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202850.VnpKijtXjr0h7qYqYa_8c38SBlgD3ZrCi_LeDxpZZLM@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a5fc916f86bd..11011f08ba91 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1169,6 +1169,10 @@ let
       pkg-config
       gdal # for gdal-config
     ];
+    walkability = with pkgs; [
+      cargo
+      rustc
+    ];
     watcher = with pkgs; [
       cmake
       which
