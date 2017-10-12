From: "Harmen" <alicebob@lijzij.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: use absolute dir in getGoDirs()
Date: Thu, 12 Oct 2017 13:53:27 +0000
Message-ID: <30350.patch.6cae9e71273f@nixpkgs.nixlore.dev>
In-Reply-To: <30350@nixpkgs.nixlore.dev>
References: <30350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30350/commits/6cae9e71273fa95304a72e10e9a4ae64a50191a2
X-GitHub-Login: alicebob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 5a1a0eb52eb3..500fb8f76cb0 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -140,7 +140,7 @@ go.stdenv.mkDerivation (
       if [ -n "$subPackages" ]; then
         echo "$subPackages" | sed "s,\(^\| \),\1$goPackagePath/,g"
       else
-        pushd go/src >/dev/null
+        pushd "$NIX_BUILD_TOP/go/src" >/dev/null
         find "$goPackagePath" -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort | uniq
         popd >/dev/null
       fi
