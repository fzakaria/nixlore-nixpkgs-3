From: "vinymeuh" <vinymeuh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srecord: runs on any flavor of Unix, not only Linux
Date: Sun, 30 Jul 2017 13:12:19 +0000
Message-ID: <27768.patch.db5ea8556637@nixpkgs.nixlore.dev>
In-Reply-To: <27768@nixpkgs.nixlore.dev>
References: <27768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27768/commits/db5ea8556637bef9e721de1abe505908ca274028
X-GitHub-Login: vinymeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/srecord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/srecord/default.nix b/pkgs/development/tools/misc/srecord/default.nix
index 9d0e2d7430e8..94a452ce0836 100644
--- a/pkgs/development/tools/misc/srecord/default.nix
+++ b/pkgs/development/tools/misc/srecord/default.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     homepage = http://srecord.sourceforge.net/;
     license = licenses.gpl3Plus;
     maintainers = [ maintainers.bjornfor ];
-    platforms = platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
