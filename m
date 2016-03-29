From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] Fix fetchbower by quoting arguments.
Date: Tue, 29 Mar 2016 14:52:26 +0000
Message-ID: <14301.patch.c833f5e537d7@nixpkgs.nixlore.dev>
In-Reply-To: <14301@nixpkgs.nixlore.dev>
References: <14301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14301/commits/c833f5e537d773afe45d6401362bc0c22e3841ac
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbower/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchbower/default.nix b/pkgs/build-support/fetchbower/default.nix
index 7c6b1a8a0983..057beb999b23 100644
--- a/pkgs/build-support/fetchbower/default.nix
+++ b/pkgs/build-support/fetchbower/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetch-bower, git }: name: version: target: outputHash: stdenv.mkDerivation {
   name = "${name}-${version}";
   buildCommand = ''
-    out=$PWD/out fetch-bower ${name} ${version} ${target}
+    out=$PWD/out fetch-bower "${name}" "${version}" "${target}"
     cp -R out $out
   '';
   outputHashMode = "recursive";
