From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs: fix static build code generation
Date: Fri, 25 Dec 2026 15:54:32 +0000
Message-ID: <607273.patch.d8b8b658ab34@nixpkgs.nixlore.dev>
In-Reply-To: <607273@nixpkgs.nixlore.dev>
References: <607273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607273/commits/d8b8b658ab344675d28af91164382af8c66641ed
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `preBuild`, `go generate ./commands` compiles and runs a build-time
generator with `CC= GOOS= GOARCH=`. Under `pkgsStatic`, Go still defaults
to external linking and fails trying to invoke `gcc` / `runtime/cgo`.

Set `CGO_ENABLED=0` and `GOFLAGS=-ldflags=-linkmode=internal` for the
`go generate` invocation so it links internally without needing a C
compiler.
---
 pkgs/by-name/gi/git-lfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
index bfa7dc11d1e5..8b86f646bef5 100644
--- a/pkgs/by-name/gi/git-lfs/package.nix
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
   subPackages = [ "." ];
 
   preBuild = ''
-    CC= GOOS= GOARCH= go generate ./commands
+    CGO_ENABLED=0 CC= GOOS= GOARCH= GOFLAGS=-ldflags=-linkmode=internal go generate ./commands
   '';
 
   postBuild = ''
