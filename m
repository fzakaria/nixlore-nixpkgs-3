From: "Nathan Zadoks" <nathan@nathan7.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockerTools: disable compression in tarsum.go
Date: Sat, 02 Jul 2016 06:23:30 +0000
Message-ID: <16660.patch.b9284e445b3d@nixpkgs.nixlore.dev>
In-Reply-To: <16660@nixpkgs.nixlore.dev>
References: <16660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16660/commits/b9284e445b3d27532c3493eb0fc09822b949e817
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, tarsum would compress the (discarded) tarball produced.
That's a waste of CPU, and a waste of time.
---
 pkgs/build-support/docker/tarsum.go | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/tarsum.go b/pkgs/build-support/docker/tarsum.go
index 81a3341fff03..ad33bbac75b4 100644
--- a/pkgs/build-support/docker/tarsum.go
+++ b/pkgs/build-support/docker/tarsum.go
@@ -9,7 +9,7 @@ import (
 )
 
 func main() {
-	ts, err := tarsum.NewTarSum(os.Stdin, false, tarsum.Version1)
+	ts, err := tarsum.NewTarSum(os.Stdin, true, tarsum.Version1)
 	if err != nil {
 		fmt.Println(err)
 		os.Exit(1)
