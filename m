From: "Jonathan Curran" <jonathan.curran@rstudio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix nix-shell command example in python docs
Date: Fri, 03 Nov 2017 15:30:50 +0000
Message-ID: <31197.patch.c67a6482a3b7@nixpkgs.nixlore.dev>
In-Reply-To: <31197@nixpkgs.nixlore.dev>
References: <31197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31197/commits/c67a6482a3b717e6091b9b8f1d93367d97693d65
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-shell command here is incorrect AFAICT.  `-i` is supposed to specify the interpreter and `-p` specifies the packages.
---
 doc/languages-frameworks/python.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
index 7bdbbbd903a0..0ff7c4ba77e9 100644
--- a/doc/languages-frameworks/python.md
+++ b/doc/languages-frameworks/python.md
@@ -165,7 +165,7 @@ run the script in the `python3` shell.
 
 ```py
 #! /usr/bin/env nix-shell
-#! nix-shell -i 'python3.withPackages(ps: [ps.numpy])'
+#! nix-shell -i python3 -p 'python3.withPackages(ps: [ps.numpy])'
 
 import numpy
 
