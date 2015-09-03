From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <deroiste@syslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "jack2: 1.9.10 -> 2015-06-02"
Date: Thu, 03 Sep 2015 12:26:59 +0000
Message-ID: <9635.patch.160059a59b40@nixpkgs.nixlore.dev>
In-Reply-To: <9635@nixpkgs.nixlore.dev>
References: <9635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9635/commits/160059a59b40cc261fbaddb699ce7e7c1282e618
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fd829968c7b6734e04d7c720d51a174b4e8a8412.
---
 pkgs/misc/jackaudio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index eb80937b6a35..47511cf58b0e 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation rec {
   name = "${prefix}jack2-${version}";
-  version = "2015-06-02";
+  version = "1.9.10";
 
   src = fetchFromGitHub {
     owner = "jackaudio";
     repo = "jack2";
-    rev = "b5bceb50c708f55cc569c3e1f0f1876a49fbdade";
-    sha256 = "0dc00729wkbxnbhnmyfam1wdwd5m8jvrjccypb32bj072jqaqaw7";
+    rev = "v${version}";
+    sha256 = "1a2213l7x6sgqg2hq3yhnpvvvqyskhsmx8j3z0jgjsqwz9xa3wbr";
   };
 
   nativeBuildInputs = [ pkgconfig python makeWrapper ];
