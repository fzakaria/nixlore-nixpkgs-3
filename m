From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixpkgs release: remove macOS hack
Date: Fri, 11 Aug 2017 23:19:01 +0000
Message-ID: <28174.patch.0065365bdf7d@nixpkgs.nixlore.dev>
In-Reply-To: <28174@nixpkgs.nixlore.dev>
References: <28174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174/commits/0065365bdf7d9487fb396a2a5a335d0257a79b73
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was needed for testing previously
see:

https://github.com/NixOS/nixpkgs/pull/28174#pullrequestreview-55944725
---
 pkgs/top-level/release.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index f59b2debe86c..4a946a93003c 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -126,9 +126,6 @@ let
         pandas = unix;
         scikitlearn = unix;
       };
-
-      # hack around broken eval of non-linux packages for now.
-      tests.macOSSierraShared = darwin;
     } ));
 
 in jobs
