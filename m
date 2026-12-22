From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] omp: add an optional python runtime
Date: Tue, 22 Dec 2026 20:03:05 +0000
Message-ID: <606099.patch.441c7789e572@nixpkgs.nixlore.dev>
In-Reply-To: <606099@nixpkgs.nixlore.dev>
References: <606099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606099/commits/441c7789e572fd0d339dad05836a20497a33b2e3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.2 Sol medium in pi/1.11.0
---
 pkgs/by-name/om/omp/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 97390c8943b2..9eee86952e94 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -23,6 +23,8 @@
   zstd,
   nix-update-script,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
+  python3,
+  pythonSupport ? true,
 }:
 let
   inherit (stdenv.hostPlatform) node;
@@ -222,7 +224,9 @@ stdenv.mkDerivation (finalAttrs: {
     } \) -exec rm -rf {} +
     find $out/lib/omp/node_modules -type f -name '*.exe' -delete
 
-    makeWrapper "${lib.getExe bun}" "$out/bin/omp" --add-flags "$out/lib/omp/packages/coding-agent/dist/cli.js"
+    makeWrapper "${lib.getExe bun}" "$out/bin/omp" \
+      --add-flags "$out/lib/omp/packages/coding-agent/dist/cli.js" \
+      ${lib.optionalString pythonSupport "--suffix PATH : ${lib.makeBinPath [ python3 ]}"}
 
     runHook postInstall
   '';
