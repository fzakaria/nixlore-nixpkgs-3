From: "Robret Soeldner" <r.soeldner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix description and url
Date: Fri, 28 Dec 2018 12:52:35 +0000
Message-ID: <53007.patch.dcd020395bef@nixpkgs.nixlore.dev>
In-Reply-To: <53007@nixpkgs.nixlore.dev>
References: <53007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53007/commits/dcd020395befa9b11b66c4ebbc026eb9d4b2730d
X-GitHub-Login: rsoeldner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/argtable2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/argtable2/default.nix b/pkgs/tools/misc/argtable2/default.nix
index 2a08b7c2861a..e1eafac625b6 100644
--- a/pkgs/tools/misc/argtable2/default.nix
+++ b/pkgs/tools/misc/argtable2/default.nix
@@ -7,13 +7,13 @@ stdenv.mkDerivation rec {
   version = "2.13";
 
   src = fetchurl {
-    url = http://prdownloads.sourceforge.net/argtable/argtable2-13.tar.gz;
+    url = mirror://sourceforge/argtable/argtable2-13.tar.gz;
     sha256 = "1gyxf4bh9jp5gb3l6g5qy90zzcf3vcpk0irgwbv1lc6mrskyhxwg";
   };
 
   meta = with stdenv.lib; {
     homepage = https://www.argtable.org/;
-    description = "A Cross-Platform, Single-File, ANSI C Command-Line Parsing Library";
+    description = "A Cross-Platform, ANSI C Command-Line Parsing Library";
     license = licenses.bsd3;
     maintainers = with maintainers; [ rsoeldner ];
   };
