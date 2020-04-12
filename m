From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] stdenv: handle tarballs under structured attrs
Date: Sun, 12 Apr 2020 00:44:32 +0000
Message-ID: <85042.patch.30e0939c8016@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/30e0939c80160e2ddea88502202ca992f8dd7e60
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the specification for this attr is that the elements are
glob patterns, this line where we use it will stay `[*]` (vs. `[@]`)
and unquoted even in a fully structured-attrs future.
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 637126699424..4f2e19b5fb95 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1307,7 +1307,7 @@ distPhase() {
         # Note: don't quote $tarballs, since we explicitly permit
         # wildcards in there.
         # shellcheck disable=SC2086
-        cp -pvd ${tarballs:-*.tar.gz} "$out/tarballs"
+        cp -pvd ${tarballs[*]:-*.tar.gz} "$out/tarballs"
     fi
 
     runHook postDist
