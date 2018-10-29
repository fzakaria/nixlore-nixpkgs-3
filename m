From: "Ava Barron" <mztriz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SC2086: Double quote to prevent globbing and word splitting.
Date: Mon, 29 Oct 2018 21:45:09 +0000
Message-ID: <49427.patch.450c8ea19614@nixpkgs.nixlore.dev>
In-Reply-To: <49427@nixpkgs.nixlore.dev>
References: <49427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49427/commits/450c8ea19614060bbd6c2699ab4a01959a43bbe8
X-GitHub-Login: asbarron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SC2086: Double quote to prevent globbing and word splitting.
---
 nixos/lib/make-system-tarball.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
index 90bdcdbe9565..c89812255b71 100644
--- a/nixos/lib/make-system-tarball.sh
+++ b/nixos/lib/make-system-tarball.sh
@@ -43,7 +43,7 @@ for ((n = 0; n < ${#objects[*]}; n++)); do
     symlink=${symlinks[$n]}
     if test "$symlink" != "none"; then
         mkdir -p $(dirname ./"$symlink")
-        ln -s $object ./"$symlink"
+        ln -s "$object" ./"$symlink"
     fi
 done
 
