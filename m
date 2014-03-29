From: "Maxim Ivanov" <ivanov.maxim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Don't hardcode shell, use $SHELL instead
Date: Sat, 29 Mar 2014 15:15:37 +0000
Message-ID: <2063.patch.e7d5e1cdbc48@nixpkgs.nixlore.dev>
In-Reply-To: <2063@nixpkgs.nixlore.dev>
References: <2063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2063/commits/e7d5e1cdbc4844e0d9b491ad86a8440314f6b73f
X-GitHub-Login: redbaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/scatter_output.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/scatter_output.sh b/pkgs/build-support/setup-hooks/scatter_output.sh
index 79118392094d..f2a501c55e4f 100644
--- a/pkgs/build-support/setup-hooks/scatter_output.sh
+++ b/pkgs/build-support/setup-hooks/scatter_output.sh
@@ -38,7 +38,7 @@ scatter_files() {
 	    rm -r $f
 	    rmdir --ignore-fail-on-non-empty $(dirname $f)
 	done
-	find ${!o} -type f -exec /bin/sh -c 'patchelf --set-rpath $(patchelf --print-rpath {} 2>/dev/null):'${!o}'/lib {} 2>/dev/null && patchelf --shrink-rpath {}' \;
+	find ${!o} -type f -exec $SHELL -c 'patchelf --set-rpath $(patchelf --print-rpath {} 2>/dev/null):'${!o}'/lib {} 2>/dev/null && patchelf --shrink-rpath {}' \;
     done
     eval $save_nullglob
 }
