From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] [Golang] Link src root w/package path prefix in nix-shell
Date: Tue, 11 Sep 2018 23:34:09 +0000
Message-ID: <46553.patch.bda13a8ed635@nixpkgs.nixlore.dev>
In-Reply-To: <46553@nixpkgs.nixlore.dev>
References: <46553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46553/commits/bda13a8ed6351ae7d342ed38cc30708fb719078e
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A buildGoPackage derivation does not have its project root
linked correctly in $GOPATH within nix-shell. This causes
go build/run/test to all fail. $PWD is on $GOPATH, but the
code there is not nested under a directory matching the
import path, so imports fail.
---
 pkgs/development/go-modules/generic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 9b6f80e0f837..9a714a3b773d 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -197,6 +197,8 @@ go.stdenv.mkDerivation (
 
   shellHook = ''
     d=$(mktemp -d "--suffix=-$name")
+    mkdir -p "$d/src/$(dirname "${goPackagePath}")"
+    ln -s $PWD "$d/src/${goPackagePath}"
   '' + toString (map (dep: ''
      mkdir -p "$d/src/$(dirname "${dep.goPackagePath}")"
      ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
