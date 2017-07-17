From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hid-listen: change platforms to linux only
Date: Mon, 17 Jul 2017 19:32:08 +0000
Message-ID: <27455.patch.dbe79a7d207b@nixpkgs.nixlore.dev>
In-Reply-To: <27455@nixpkgs.nixlore.dev>
References: <27455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27455/commits/dbe79a7d207b29c35a382a73ffa125fe2ca42d18
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package fails to build on darwin, it doesn't seem clang compatible
and hardcodes certain framework paths
---
 pkgs/tools/misc/hid-listen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hid-listen/default.nix b/pkgs/tools/misc/hid-listen/default.nix
index 916a6afa66b1..0ebad4f7117d 100644
--- a/pkgs/tools/misc/hid-listen/default.nix
+++ b/pkgs/tools/misc/hid-listen/default.nix
@@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
     homepage = https://www.pjrc.com/teensy/hid_listen.html;
     license = licenses.gpl3;
     maintainers = with maintainers; [ tomsmeets ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
