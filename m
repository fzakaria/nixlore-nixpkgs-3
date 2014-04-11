From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't preserve hard links in the initrd.
Date: Fri, 11 Apr 2014 19:04:43 +0000
Message-ID: <2210.patch.90cc5ed2a011@nixpkgs.nixlore.dev>
In-Reply-To: <2210@nixpkgs.nixlore.dev>
References: <2210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2210/commits/90cc5ed2a011e03979de367b64ef3858c18582cf
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Hard linked files seem to get unpacked as zero-length.)
---
 pkgs/build-support/kernel/make-initrd.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 17b261f98407..17939a81f872 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -31,7 +31,7 @@ storePaths=$(perl $pathsFromGraph closure-*)
 
 # Paths in cpio archives *must* be relative, otherwise the kernel
 # won't unpack 'em.
-(cd root && cp -prd --parents $storePaths .)
+(cd root && cp -pr --parents $storePaths .)
 
 
 # Put the closure in a gzipped cpio archive.
