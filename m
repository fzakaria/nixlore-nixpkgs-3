From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] passless: fix build with rust 1.100
Date: Wed, 30 Dec 2026 13:22:54 +0000
Message-ID: <609424.patch.3c6ee141a73a@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/3c6ee141a73a2cf4cdb10d111418e386dcd4bbc3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/pa/passless/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passless/package.nix b/pkgs/by-name/pa/passless/package.nix
index 1e262ec1d87f..25aebf234299 100644
--- a/pkgs/by-name/pa/passless/package.nix
+++ b/pkgs/by-name/pa/passless/package.nix
@@ -34,11 +34,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udev
   ];
 
+  postPatch = ''
+    substituteInPlace cmd/passless/tests/cli_integration.rs \
+      --replace-fail 'let bin = passless_bin();' 'let bin = env!("CARGO_BIN_EXE_passless");'
+  '';
+
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
     install -Dm644 contrib/udev/* $out/etc/udev/rules.d
 
-    export COMPLETIONS="target/${stdenv.targetPlatform.config}/$cargoBuildType/build/passless-rs-*/out/completions"
+    export COMPLETIONS="target/${stdenv.targetPlatform.config}/$cargoBuildType/build/passless-rs/*/out/completions"
 
     installShellCompletion --cmd passless \
       --bash $COMPLETIONS/passless.bash \
