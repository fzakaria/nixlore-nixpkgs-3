From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoPackage: shellHook linking $src into $GOPATH
Date: Mon, 16 May 2016 03:40:49 +0000
Message-ID: <15490.patch.602cd0bcb1d9@nixpkgs.nixlore.dev>
In-Reply-To: <15490@nixpkgs.nixlore.dev>
References: <15490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15490/commits/602cd0bcb1d9e45f2ea158b6bb75115d5e9d0a5f
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 89258062f263..d798d8427420 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -155,6 +155,13 @@ go.stdenv.mkDerivation (
     done < <(find $bin/bin -type f 2>/dev/null)
   '';
 
+  shellHook = ''
+    d=$(mktemp -d "--suffix=-$name")
+    mkdir -p "$d/src/$(dirname "$goPackagePath")"
+    ln -s "$src" "$d/src/$goPackagePath"
+    export GOPATH="$d:$GOPATH"
+  '';
+
   disallowedReferences = lib.optional (!allowGoReference) go
     ++ lib.optional (!dontRenameImports) govers;
 
