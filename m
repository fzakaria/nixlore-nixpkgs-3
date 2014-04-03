From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] gcc-wrapper: don't fail when cpp doesn't exist
Date: Thu, 03 Apr 2014 14:41:48 +0000
Message-ID: <2116.patch.1ed628acb21f@nixpkgs.nixlore.dev>
In-Reply-To: <2116@nixpkgs.nixlore.dev>
References: <2116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2116/commits/1ed628acb21fd8ee7d6b70947b2fbbd61d13ec01
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixup for 1d3917bb #1820. Gnatboot doesn't have cpp.
---
 pkgs/build-support/gcc-wrapper/builder.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/gcc-wrapper/builder.sh b/pkgs/build-support/gcc-wrapper/builder.sh
index b19f2dc067c4..c79680712ee7 100644
--- a/pkgs/build-support/gcc-wrapper/builder.sh
+++ b/pkgs/build-support/gcc-wrapper/builder.sh
@@ -154,7 +154,7 @@ then
     ln -sv g++ $out/bin/c++
 fi
 
-mkGccWrapper $out/bin/cpp $gccPath/cpp
+mkGccWrapper $out/bin/cpp $gccPath/cpp || true
 
 if mkGccWrapper $out/bin/gfortran $gccPath/gfortran
 then
