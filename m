From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] stdenv unzip hook: fixup
Date: Mon, 08 Sep 2014 17:09:21 +0000
Message-ID: <4003.patch.a03c99a640de@nixpkgs.nixlore.dev>
In-Reply-To: <4003@nixpkgs.nixlore.dev>
References: <4003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4003/commits/a03c99a640de8a6539dbf9c7bf2d364ffadc5cad
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @cstrahan.
---
 pkgs/tools/archivers/unzip/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/unzip/setup-hook.sh b/pkgs/tools/archivers/unzip/setup-hook.sh
index 4cad0fe7e91b..4055d2fab512 100644
--- a/pkgs/tools/archivers/unzip/setup-hook.sh
+++ b/pkgs/tools/archivers/unzip/setup-hook.sh
@@ -1,5 +1,5 @@
 unpackCmdHooks+=(_tryUnzip)
 _tryUnzip() {
-    if ! [[ "foo.zip" =~ \.zip$ ]]; then return 1; fi
+    if ! [[ "$curSrc" =~ \.zip$ ]]; then return 1; fi
     unzip -qq "$curSrc"
 }
