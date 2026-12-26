From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contrast: fix build with newer rustc
Date: Sat, 26 Dec 2026 09:40:36 +0000
Message-ID: <607572.patch.44e6bcc131d4@nixpkgs.nixlore.dev>
In-Reply-To: <607572@nixpkgs.nixlore.dev>
References: <607572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607572/commits/44e6bcc131d4e9e0c186feccefdfa43e2f712d1f
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (deepseek-v4.1-flash)
---
 pkgs/by-name/co/contrast/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/contrast/package.nix b/pkgs/by-name/co/contrast/package.nix
index 9f04c4658031..96d92a7f6f87 100644
--- a/pkgs/by-name/co/contrast/package.nix
+++ b/pkgs/by-name/co/contrast/package.nix
@@ -37,6 +37,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-Nj5MkYDeYUzgqegCbPt/XofSCw8ULFXAD7XHNecPznc=";
   };
 
+  # Fix build with newer rustc: ashpd 0.9.1 hits a type inference regression
+  # in `SetSelection` due to a missing `()` return type annotation.
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy"/*/ashpd-0.9.1/src/desktop/clipboard.rs \
+      --replace-fail 'self.0.call("SetSelection"' 'self.0.call::<()>("SetSelection"'
+  '';
+
   nativeBuildInputs = [
     desktop-file-utils
     gettext
