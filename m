From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] my-env: Be more explicit about expecting bash
Date: Mon, 07 Jul 2014 21:45:41 +0000
Message-ID: <3207.patch.d7878c661242@nixpkgs.nixlore.dev>
In-Reply-To: <3207@nixpkgs.nixlore.dev>
References: <3207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3207/commits/d7878c6612426461167a462b97b4d9058efe2cf7
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script itself and the script that will be sourced does expect bash, rather
than plain sh. Putting bash in the she-bang makes this more explicit. It is
still going to be replaced by the path to the exact bash installation inside
`/nix/store`.
---
 pkgs/misc/my-env/loadenv.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/my-env/loadenv.sh b/pkgs/misc/my-env/loadenv.sh
index a162f8b853ac..abf0cac52d9e 100644
--- a/pkgs/misc/my-env/loadenv.sh
+++ b/pkgs/misc/my-env/loadenv.sh
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/bin/bash
 
 OLDPATH="$PATH"
 OLDTZ="$TZ"
