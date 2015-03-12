From: "Antoine R. Dumont" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Adapt code according to @lethalman's review
Date: Thu, 12 Mar 2015 21:27:48 +0000
Message-ID: <6777.patch.86062d7a952c@nixpkgs.nixlore.dev>
In-Reply-To: <6777@nixpkgs.nixlore.dev>
References: <6777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6777/commits/86062d7a952c9e8cdb0b370cedf1b010e0864bb4
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use ${bash}/bin/bash
- We cannot use oraclejre7 because sqldeveloper wants a jdk.
---
 pkgs/development/tools/database/sqldeveloper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/sqldeveloper/default.nix b/pkgs/development/tools/database/sqldeveloper/default.nix
index 031c004ef520..9a0afdc8e1d1 100644
--- a/pkgs/development/tools/database/sqldeveloper/default.nix
+++ b/pkgs/development/tools/database/sqldeveloper/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, makeWrapper, requireFile, unzip, oraclejdk7}:
+{ stdenv, makeWrapper, requireFile, unzip, oraclejdk7, bash}:
 
 stdenv.mkDerivation rec {
   version = "4.0.3.16.84";
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildCommand = ''
     mkdir -p $out/bin
     # patch to be able to install a sqldeveloper wrapper script compliant with nix's bin folder once installed
-    echo -e '#!/bin/bash\ncd "`dirname $0`"/../sqldeveloper/bin && bash sqldeveloper $*' >> $out/bin/sqldeveloper
+    echo -e '#!${bash}/bin/bash\ncd "`dirname $0`"/../sqldeveloper/bin && ${bash}/bin/bash sqldeveloper $*' >> $out/bin/sqldeveloper
 
     cd $out
     unzip ${src}
