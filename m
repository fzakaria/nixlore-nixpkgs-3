From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: explicitly set name for fetch derivations
Date: Wed, 30 Dec 2026 05:11:06 +0000
Message-ID: <609288.patch.a2aed8d48ed1@nixpkgs.nixlore.dev>
In-Reply-To: <609288@nixpkgs.nixlore.dev>
References: <609288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609288/commits/a2aed8d48ed13dca04d1cd1e05812f180a98b794
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes for cleaner `nix store diff-closures` output as the models
won't show as changed if only the version changes but not the actual
hash
---
 pkgs/by-name/ph/photoprism/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 3c1a664bff4b..6baebb659a59 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -37,6 +37,7 @@ let
     { name, hash }:
     fetchzip {
       inherit hash;
+      name = "photoprism-model-${name}";
       extension = "zip";
       url = "https://dl.photoprism.app/tensorflow/${name}.zip?${version}";
       stripRoot = false;
@@ -48,6 +49,7 @@ let
       inherit name;
       file = fetchurl {
         inherit hash;
+        name = "photoprism-model-${name}";
         url = "https://dl.photoprism.app/onnx/models/${name}?${version}";
       };
     };
