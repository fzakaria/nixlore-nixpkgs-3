From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] adoptopenjdk-bin: use python-withPackages for shebang
Date: Sat, 22 Dec 2018 09:33:20 +0000
Message-ID: <52667.patch.5a02f3bb7fb9@nixpkgs.nixlore.dev>
In-Reply-To: <52667@nixpkgs.nixlore.dev>
References: <52667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52667/commits/5a02f3bb7fb9824535b95f0239fa0acd8f4ac741
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: bennofs <benno.fuenfstueck@gmail.com>
(cherry picked from commit 682d1befd9cd1b044b945e47a1d92d2761dac443)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
index a410501de0ad..66e1abd05e90 100755
--- a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
+++ b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell --pure -i python3 -p python3 -p python3Packages.requests
+#!nix-shell --pure -i python3 -p "python3.withPackages (ps: with ps; [ requests ])"
 
 import json
 import re
