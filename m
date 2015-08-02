From: "Anton Fedotov" <ad.fedotov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-modules: This patch fixes an error with copying sources during installPhase if src of go module conatins file with spaces
Date: Sun, 02 Aug 2015 03:38:00 +0000
Message-ID: <9085.patch.7befa9c472f9@nixpkgs.nixlore.dev>
In-Reply-To: <9085@nixpkgs.nixlore.dev>
References: <9085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9085/commits/7befa9c472f98dbf0d44ec3af193225a3d1cb548
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 1d259da14152..907f9e28b677 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -117,7 +117,7 @@ go.stdenv.mkDerivation (
         find . -type f | while read f; do
           echo "$f" | grep -q '^./\(src\|pkg/[^/]*\)/${goPackagePath}' || continue
           mkdir -p "$(dirname "$out/share/go/$f")"
-          cp $NIX_BUILD_TOP/go/$f $out/share/go/$f
+          cp "$NIX_BUILD_TOP/go/$f" "$out/share/go/$f"
         done)
     fi
 
