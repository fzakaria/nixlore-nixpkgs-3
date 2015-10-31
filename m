From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lilypond: allow build on darwin
Date: Sat, 31 Oct 2015 10:19:39 +0000
Message-ID: <10741.patch.173ce7a7e88b@nixpkgs.nixlore.dev>
In-Reply-To: <10741@nixpkgs.nixlore.dev>
References: <10741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10741/commits/173ce7a7e88b05fea0d3bd5bdc0f19b124978262
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 9021092d9280..21df615d6616 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec{
     homepage = http://lilypond.org/;
     license = licenses.gpl3;
     maintainers = [ maintainers.marcweber ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 
   patches = [ ./findlib.patch ];
