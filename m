From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchwork: 3.11.4 -> 3.14.1
Date: Mon, 17 Jun 2019 19:56:16 +0000
Message-ID: <63374.patch.ec3c9011fc52@nixpkgs.nixlore.dev>
In-Reply-To: <63374@nixpkgs.nixlore.dev>
References: <63374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63374/commits/ec3c9011fc527250ddafd3c1406ae6d5c0d4ee29
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/networking/ssb/patchwork/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
index c8b8b5ef333c..61432c17b96d 100644
--- a/pkgs/applications/networking/ssb/patchwork/default.nix
+++ b/pkgs/applications/networking/ssb/patchwork/default.nix
@@ -12,12 +12,12 @@
 stdenv.mkDerivation rec {
   # latest version that runs without errors
   # https://github.com/ssbc/patchwork/issues/972
-  version = "3.11.4";
+  version = "3.14.1";
   pname = "patchwork";
 
   src = fetchurl {
-    url = "https://github.com/ssbc/patchwork/releases/download/v${version}/Patchwork-${version}-linux-x86_64.AppImage";
-    sha256 = "1blsprpkvm0ws9b96gb36f0rbf8f5jgmw4x6dsb1kswr4ysf591s";
+    url = "https://github.com/ssbc/patchwork/releases/download/v${version}/ssb-patchwork-${version}-x86_64.AppImage";
+    sha256 = "01vsldabv9nmbx8kzlgw275zykm72s1dxglnaq4jz5vbysbyn0qd";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
