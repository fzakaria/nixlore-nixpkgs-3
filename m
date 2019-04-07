From: "David Meister" <thedavidmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] use pname for patchwork
Date: Sun, 07 Apr 2019 12:23:50 +0000
Message-ID: <59111.patch.47e69dc55f6b@nixpkgs.nixlore.dev>
In-Reply-To: <59111@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111/commits/47e69dc55f6b4af400ce021c1fa77a968f187605
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ssb/patchwork/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
index 8783c25f8bd5..f19bed3948b1 100644
--- a/pkgs/applications/networking/ssb/patchwork/default.nix
+++ b/pkgs/applications/networking/ssb/patchwork/default.nix
@@ -9,14 +9,11 @@
  wrapGAppsHook,
 }:
 
-let
+stdenv.mkDerivation rec {
   # latest version that runs without errors
   # https://github.com/ssbc/patchwork/issues/972
   version = "3.11.4";
-in
-
-stdenv.mkDerivation rec {
-  name = "patchwork-${version}";
+  pname = "patchwork";
 
   src = fetchurl {
     url = "https://github.com/ssbc/patchwork/releases/download/v${version}/Patchwork-${version}-linux-x86_64.AppImage";
