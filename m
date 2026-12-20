From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsx: add install check running a TypeScript file
Date: Sun, 20 Dec 2026 02:43:14 +0000
Message-ID: <604914.patch.f64a152e8a32@nixpkgs.nixlore.dev>
In-Reply-To: <604914@nixpkgs.nixlore.dev>
References: <604914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604914/commits/f64a152e8a3230f62e3d6ae40303b11b973826d0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index 9205d0384402..ba4e441b8c2b 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -101,6 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
   doInstallCheck = true;
+  # testing just `--version` misses a broken loader
+  postInstallCheck = ''
+    $out/bin/tsx -e 'enum E { A }'
+  '';
 
   passthru.updateScript = nix-update-script { };
 
