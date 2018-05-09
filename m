From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build GHC 8.4.2 for android
Date: Wed, 09 May 2018 06:50:49 +0000
Message-ID: <40194.c387638309@nixpkgs.nixlore.dev>
In-Reply-To: <40194@nixpkgs.nixlore.dev>
References: <40194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40194#issuecomment-387638309
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so the ghcHEAD commit isn't in the 8.4.2 commit's history, so I had to work in a different pattern from their common ancestor.
```
$ git merge-base e1d4140be4d2a1508015093b69e1ef53516e1eb6 28595b7ab619d9a812cce23a546d7deabb486372
595f60fd55cc0305883c8a0b382a4b9718a0e0d8
```
ghc/ghc@595f60fd55cc0305883c8a0b382a4b9718a0e0d8 is *also* broken in the same way, so the fix came on master (as an ancestor of ghc/ghc@e1d4140be4d2a1508015093b69e1ef53516e1eb6) after 8.4 was cut. Thus, I did a bisect on https://github.com/ghc/ghc/compare/595f60fd55cc0305883c8a0b382a4b9718a0e0d8...e1d4140be4d2a1508015093b69e1ef53516e1eb6, and found ghc/ghc@1ecbe9ccb10f42dc5b133ffb2c7b1e9247b1ba52 as the commit that fixed it.
```
$ git show 1ecbe9ccb10f42dc5b133ffb2c7b1e9247b1ba52
commit 1ecbe9ccb10f42dc5b133ffb2c7b1e9247b1ba52
Author: Sergei Trofimovich <slyfox@gentoo.org>
Date:   Tue Dec 5 07:51:16 2017 +0000

    utils/hsc2hs: update submodule
    
    This pulls single change to fix building of cross-compilers:
    * ghc.mk: Use the same conditional install logic from unlit
    
    Signed-off-by: Sergei Trofimovich <slyfox@gentoo.org>
    
    Reviewers: bgamari
    
    Reviewed By: bgamari
    
    Subscribers: rwbarton, thomie, carter
    
    Differential Revision: https://phabricator.haskell.org/D4248

diff --git a/utils/hsc2hs b/utils/hsc2hs
index 9483ad1006..738f3666c8 160000
--- a/utils/hsc2hs
+++ b/utils/hsc2hs
@@ -1 +1 @@
-Subproject commit 9483ad10064fbbb97ab525280623826b1ef63959
+Subproject commit 738f3666c878ee9e79c3d5e819ef8b3460288edf
```
So I guess this is no surprise :P
