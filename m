From: "YUBIZ" <k.sein1016@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unityhub: add libraries for Android Build Support
Date: Thu, 24 Dec 2026 02:04:51 +0000
Message-ID: <606744.patch.f15f1dd73547@nixpkgs.nixlore.dev>
In-Reply-To: <606744@nixpkgs.nixlore.dev>
References: <606744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606744/commits/f15f1dd73547938a2888211584fe13e0939f7dac
X-GitHub-Login: YUBIZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/un/unityhub/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index fc9e722735e7..0363bb1ff816 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -118,6 +118,18 @@ stdenv.mkDerivation (finalAttrs: {
           withTermlib = true;
         })
 
+        # Android Build Support dependencies
+        libxcrypt-legacy
+        libxi
+        libxrender
+        ncurses5
+        python311 # libpython3.11.so.1.0 of lldb in the NDK
+        # libncurses.so.5 and libtinfo.so.5 of the SDK build tools
+        (ncurses5.override {
+          unicodeSupport = false;
+          withTermlib = true;
+        })
+
         # Unity Bug Reporter specific dependencies
         libice
         libsm
