From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devcontainer: 0.92.0 -> 0.93.0
Date: Mon, 28 Dec 2026 12:24:33 +0000
Message-ID: <608446.patch.612818e628df@nixpkgs.nixlore.dev>
In-Reply-To: <608446@nixpkgs.nixlore.dev>
References: <608446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608446/commits/612818e628df837b7f0f319383578a5943f613ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devcontainer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index a526d24612d1..41120a247124 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -16,18 +16,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "devcontainer";
-  version = "0.92.0";
+  version = "0.93.0";
 
   src = fetchFromGitHub {
     owner = "devcontainers";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bCMWFmwcnje9JrBZVxOkw6JEkgpEPw6+zXN1bcw/ATA=";
+    hash = "sha256-AJ+ZJVlshlVP6Kei58FQLcqXFFxftzv0oBuwZ+Cbx8Y=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-iWbaBlly/1L8Jz+s5bTcdeN4vld9SnrGqVQqrJIkUZw=";
+    hash = "sha256-gJ8mNHxiJuNMcCdDlh72VDo5+VLSzNkqWZmoJVzQ56Y=";
   };
 
   nativeBuildInputs = [
