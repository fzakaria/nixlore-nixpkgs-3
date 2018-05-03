From: "Michael Bishop" <michael.bishop@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runInLinuxVM: fix ext4 and crc32c-intel interactions
Date: Thu, 03 May 2018 23:10:56 +0000
Message-ID: <39954.patch.51998c675acf@nixpkgs.nixlore.dev>
In-Reply-To: <39954@nixpkgs.nixlore.dev>
References: <39954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39954/commits/51998c675acfd6b2bb4f07bc4910bca7e8a96c9c
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 08d0a358e61f..622fba0686f4 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -92,7 +92,7 @@ rec {
 
     echo "loading kernel modules..."
     for i in $(cat ${modulesClosure}/insmod-list); do
-      insmod $i
+      insmod $i || echo "warning: unable to load $i"
     done
 
     mount -t devtmpfs devtmpfs /dev
