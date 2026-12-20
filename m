From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsx: add install check running a TypeScript file
Date: Sun, 20 Dec 2026 02:43:14 +0000
Message-ID: <604914.patch.eca79ae1c01f@nixpkgs.nixlore.dev>
In-Reply-To: <604914@nixpkgs.nixlore.dev>
References: <604914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604914/commits/eca79ae1c01f02349724ce90faaaef25d883fba4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index 9205d0384402..4623cfde6d96 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -101,6 +101,11 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
   doInstallCheck = true;
+  # testing just `--version` misses a broken loader
+  postInstallCheck = ''
+    echo 'console.log("ok" as string)' > test.ts
+    [[ "$($out/bin/tsx test.ts)" == ok ]]
+  '';
 
   passthru.updateScript = nix-update-script { };
 
