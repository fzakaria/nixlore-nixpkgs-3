From: "Michael Bishop" <michael.bishop@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runInLinuxVM: fix ext4 and crc32c-intel interactions
Date: Thu, 03 May 2018 23:07:35 +0000
Message-ID: <39953.patch.a629e50b61c5@nixpkgs.nixlore.dev>
In-Reply-To: <39953@nixpkgs.nixlore.dev>
References: <39953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39953/commits/a629e50b61c534d2ccf48770b355b6a52fe1e572
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 8e8b88a9bd2d..92be6693c5b3 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -92,7 +92,7 @@ rec {
 
     echo "loading kernel modules..."
     for i in $(cat ${modulesClosure}/insmod-list); do
-      insmod $i
+      insmod $i || echo "warning: unable to load $i"
     done
 
     mount -t devtmpfs devtmpfs /dev
