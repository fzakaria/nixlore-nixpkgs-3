From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] whoops, via http
Date: Mon, 13 May 2019 20:50:55 +0000
Message-ID: <61469.patch.afa3e0b4f345@nixpkgs.nixlore.dev>
In-Reply-To: <61469@nixpkgs.nixlore.dev>
References: <61469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61469/commits/afa3e0b4f34558f9ecce636c475f1603166eaaa8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 977942cf5f17..767f2a534959 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -110,7 +110,8 @@ let
       urlPrefixes = args.urlPrefixes or [
         #http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2019/tlnet-final/archive
         #ftp://tug.org/texlive/historic/2019/tlnet-final/archive
-        file:///home/will/tl2019pretest/archive
+        #file:///home/will/tl2019pretest/archive
+        http://trypticon.cs.illinois.edu:6688/archive
       ];
 
       src = fetchurl { inherit urls sha512; };
