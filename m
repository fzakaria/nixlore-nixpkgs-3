From: "David Moody" <david.moody@scot.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: add updateScript to support automated updates
Date: Tue, 15 Dec 2026 11:20:53 +0000
Message-ID: <602728.patch.4f59d791aaba@nixpkgs.nixlore.dev>
In-Reply-To: <602728@nixpkgs.nixlore.dev>
References: <602728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602728/commits/4f59d791aaba465be00e53be86af951e4c6e2944
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextflow/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 5216104d6a00..ca5565438273 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -13,6 +13,8 @@
   bash,
   testers,
   nixosTests,
+  writeShellScript,
+  nix-update,
 }:
 let
   gradle = gradle_9;
@@ -119,6 +121,11 @@ stdenv.mkDerivation (finalAttrs: {
       --run 'export NXF_OPTS="-Duser.name=''$USER''${NXF_OPTS:+ ''$NXF_OPTS}"'
   '';
 
+  passthru.updateScript = writeShellScript "update-nextflow" ''
+    ${lib.getExe nix-update} nextflow --version-regex '^v(\d+\.\d+\.\d+)$'
+    $(nix-build -A nextflow.mitmCache.updateScript --no-out-link)
+  '';
+
   passthru.tests.default = nixosTests.nextflow;
   # versionCheckHook doesn't work as of 2024-09-23.
   # See https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2363495060
