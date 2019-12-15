From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix eval
Date: Sun, 15 Dec 2019 13:22:10 +0000
Message-ID: <75693.patch.f30b34ecc884@nixpkgs.nixlore.dev>
In-Reply-To: <75693@nixpkgs.nixlore.dev>
References: <75693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75693/commits/f30b34ecc8840bc9205f4742a9daa3e43baa5ded
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 956cce50a5fa..b3c583da51e4 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -61,7 +61,7 @@ let
       export GOCACHE=$TMPDIR/go-cache
       export GOPATH="$TMPDIR/go"
       mkdir -p "''${GOPATH}/pkg/mod/cache/download"
-      cd "${args.modRoot}"
+      cd "${modRoot}"
       runHook postConfigure
     '';
 
