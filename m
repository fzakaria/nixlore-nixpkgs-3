From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/81] allegro5: fix build with clang 23
Date: Sat, 26 Dec 2026 17:02:46 +0000
Message-ID: <607698.patch.b5cbb362a613@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/b5cbb362a613631f65e3b9ef48498f029799082d
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/al/allegro5/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/al/allegro5/package.nix b/pkgs/by-name/al/allegro5/package.nix
index 5dc0d5ac7ebd..7bbbc6328bde 100644
--- a/pkgs/by-name/al/allegro5/package.nix
+++ b/pkgs/by-name/al/allegro5/package.nix
@@ -107,6 +107,9 @@ stdenv.mkDerivation rec {
     sed -e 's@/XInput2.h@/XI2.h@g' -i CMakeLists.txt "src/"*.c
     sed -e 's@Kernel/IOKit/hidsystem/IOHIDUsageTables.h@IOKit/hid/IOHIDUsageTables.h@g' -i include/allegro5/platform/alosx.h
     sed -e 's@OpenAL/@AL/@g' -i addons/audio/openal.c
+    # Fix build with clang 23
+    substituteInPlace addons/native_dialog/osx_dialog.m \
+      --replace-fail '(NSScrollView *)textlog->tl_textview' '(ALLEGScrollView *)textlog->tl_textview'
   '';
 
   cmakeFlags = [
