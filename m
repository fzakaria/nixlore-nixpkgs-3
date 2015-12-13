From: "Yann Hodique" <hodiquey@vmware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adv_cmds: fix typo in file name
Date: Sun, 13 Dec 2015 20:06:39 +0000
Message-ID: <11689.patch.000fe587692e@nixpkgs.nixlore.dev>
In-Reply-To: <11689@nixpkgs.nixlore.dev>
References: <11689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11689/commits/000fe587692e2db8829ebd0894e7204f12a86859
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adv_cmds archive actually contains BSDmakefile, not BSDMakefile. While
that probably doesn't matter in default installations, it does matter
for case-sensitive filesystems.
---
 .../darwin/apple-source-releases/adv_cmds/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
index a0261875c102..d72afac88fee 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
@@ -19,7 +19,7 @@ in appleDerivation {
   buildInputs = [ bsdmake perl yacc flex ];
 
   patchPhase = ''
-    substituteInPlace BSDMakefile \
+    substituteInPlace BSDmakefile \
       --replace chgrp true \
       --replace /Developer/Makefiles/bin/compress-man-pages.pl true \
       --replace "ps.tproj" "" --replace "gencat.tproj" "" --replace "md.tproj" "" \
