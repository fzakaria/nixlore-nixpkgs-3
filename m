From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] add go merge fix
Date: Tue, 11 Sep 2018 23:34:11 +0000
Message-ID: <46553.patch.877092aa56f8@nixpkgs.nixlore.dev>
In-Reply-To: <46553@nixpkgs.nixlore.dev>
References: <46553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46553/commits/877092aa56f84c66620c8f6a84f292139eefb34a
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index e57c11199d41..c80c4ce22953 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -209,6 +209,8 @@ let
 
     shellHook = ''
       d=$(mktemp -d "--suffix=-$name")
+      mkdir -p "$d/src/$(dirname "${goPackagePath}")"
+      ln -s $PWD "$d/src/${goPackagePath}"
     '' + toString (map (dep: ''
        mkdir -p "$d/src/$(dirname "${dep.goPackagePath}")"
        ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
