From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-shell: Symlink src root under package path in GOPATH
Date: Wed, 03 Jul 2019 20:06:27 +0000
Message-ID: <64264.patch.1c7a8b3cfe90@nixpkgs.nixlore.dev>
In-Reply-To: <64264@nixpkgs.nixlore.dev>
References: <64264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64264/commits/1c7a8b3cfe90d258b34b1b79ae38cef430004102
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-packages/generic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 8e016fadface..09932caa01b2 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -209,6 +209,8 @@ let
 
     shellHook = ''
       d=$(mktemp -d "--suffix=-$name")
+      mkdir -p "$d/src/$(dirname "${goPackagePath}")"
+      ln -s $PWD "$d/src/${goPackagePath}"
     '' + toString (map (dep: ''
        mkdir -p "$d/src/$(dirname "${dep.goPackagePath}")"
        ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
