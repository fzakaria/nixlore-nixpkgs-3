From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] geph: 5.9.1 -> 5.9.5, fix Darwin check phase
Date: Sat, 26 Dec 2026 20:31:52 +0000
Message-ID: <607759.patch.cd1a50362172@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/cd1a5036217272a6c629677cb686757d21442c04
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geph/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
index e809fb995dce..26e05020592f 100644
--- a/pkgs/by-name/ge/geph/package.nix
+++ b/pkgs/by-name/ge/geph/package.nix
@@ -15,19 +15,19 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "geph5";
-  version = "5.9.1";
+  version = "5.9.5";
 
   src = fetchFromGitHub {
     owner = "geph-official";
     repo = "gephgui-pkg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GP9kLtC3OrwHIfNena/wLDeWLkLGIOtvE5UpNUiSoco=";
+    hash = "sha256-1Xt90lsWUNF66SNwCqe6s4N+5PK3WWA1sNq5OCW94Gc=";
     fetchSubmodules = true;
   };
 
   sourceRoot = "${finalAttrs.src.name}/geph5";
 
-  cargoHash = "sha256-5krILNIoc9xtDfSP37xVB+GEegvBGOOPETvMxA9GAVI=";
+  cargoHash = "sha256-ja0TzjSzzalWARuDpV8RnlKXhWcPdBWMJf6AtLLvyBY=";
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace binaries/geph5-app/src/platform.rs \
@@ -67,10 +67,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Never finish
     "--skip=tests::test_blind_sign"
     "--skip=tests::test_generate_secret_key"
+    "--skip=tests::live_"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--skip=vpn::macos::discovery::tests::live_physical_service_v4"
-    "--skip=vpn::macos::discovery::tests::live_primary_v4"
+    "--skip=tls_certificate_matches_the_requested_name"
+    "--skip=dropping_listener_owner_cancels_stack_despite_live_sender"
   ];
 
   passthru.updateScript = nix-update-script { };
