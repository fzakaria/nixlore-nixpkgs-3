From: "YUBIZ" <k.sein1016@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unityhub: fix shader compiler of Unity 6000.6
Date: Thu, 24 Dec 2026 02:04:50 +0000
Message-ID: <606744.patch.51d6867126bf@nixpkgs.nixlore.dev>
In-Reply-To: <606744@nixpkgs.nixlore.dev>
References: <606744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606744/commits/51d6867126bf55478243211baf86f6e930f1faec
X-GitHub-Login: YUBIZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/un/unityhub/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 868937ac2b3f..fc9e722735e7 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -111,6 +111,12 @@ stdenv.mkDerivation (finalAttrs: {
         # Unity Editor 6000 specific dependencies
         harfbuzz
         vulkan-loader
+        # libtinfo.so.6 of the shader compiler. The one in ncurses is a symlink to
+        # libncursesw.so.6, which ldconfig does not index as libtinfo.so.6.
+        (ncurses.override {
+          unicodeSupport = false;
+          withTermlib = true;
+        })
 
         # Unity Bug Reporter specific dependencies
         libice
