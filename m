From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-sq: disable tests (always fail on rust-1.100)
Date: Thu, 24 Dec 2026 16:43:05 +0000
Message-ID: <606973.patch.45e0e8516d1a@nixpkgs.nixlore.dev>
In-Reply-To: <606973@nixpkgs.nixlore.dev>
References: <606973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606973/commits/45e0e8516d1a8bbd427af9488966457fa2064d5a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the tests fail as https://hydra.nixos.org/build/358362723:

```
thread 'cli::pki::vouch::replay::sq_pki_vouch_replay' (8995) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`
```
---
 pkgs/by-name/se/sequoia-sq/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 8d908e5291bf..bebb69f5c6fd 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -55,9 +55,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # key store daemon binds a loopback socket
   __darwinAllowLocalNetworking = true;
 
-  doCheck = true;
+  # Had to disable checks and installchecks on rust 1.100 untils fixed upstream:
+  #   https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/677
+  doCheck = false;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
+  doInstallCheck = false;
   versionCheckProgramArg = "version";
 
   postInstall = ''
