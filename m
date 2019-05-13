From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] texlive: "temporarily" host on wdtz.org, please be gentle
Date: Mon, 13 May 2019 20:51:09 +0000
Message-ID: <61469.patch.7b5df638d1e3@nixpkgs.nixlore.dev>
In-Reply-To: <61469@nixpkgs.nixlore.dev>
References: <61469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61469/commits/7b5df638d1e386c504de542db5f61eea7d124b82
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 767f2a534959..227ad052dcdf 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -110,8 +110,7 @@ let
       urlPrefixes = args.urlPrefixes or [
         #http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2019/tlnet-final/archive
         #ftp://tug.org/texlive/historic/2019/tlnet-final/archive
-        #file:///home/will/tl2019pretest/archive
-        http://trypticon.cs.illinois.edu:6688/archive
+        https://wdtz.org/tlnet/
       ];
 
       src = fetchurl { inherit urls sha512; };
