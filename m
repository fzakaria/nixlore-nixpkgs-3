From: "Anton Fedotov" <ad.fedotov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-modules: This patch fixes an error with copying sources during installPhase if src of go module conatins file with spaces
Date: Sun, 02 Aug 2015 04:17:36 +0000
Message-ID: <9086.patch.f0269dd8b0c2@nixpkgs.nixlore.dev>
In-Reply-To: <9086@nixpkgs.nixlore.dev>
References: <9086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9086/commits/f0269dd8b0c2b8dafaf9d0bc3f076b2af468daed
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 72b6ad7fdf94..da7a9b179cc2 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -138,7 +138,7 @@ go.stdenv.mkDerivation (
         while read f; do
           echo "$f" | grep -q '^./\(src\|pkg/[^/]*\)/${goPackagePath}' || continue
           mkdir -p "$(dirname "$out/share/go/$f")"
-          cp $NIX_BUILD_TOP/go/$f $out/share/go/$f
+          cp "$NIX_BUILD_TOP/go/$f" "$out/share/go/$f"
         done < <(find . -type f)
         popd
     fi
