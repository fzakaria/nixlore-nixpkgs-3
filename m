From: "Gabriel Matozo" <gabriel@matozo.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gronx: 0.4.4 -> 0.4.5
Date: Sun, 20 Dec 2026 13:43:58 +0000
Message-ID: <605067.patch.0c6100f99a40@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/0c6100f99a4069be57aa4b110b005a7b7b42c137
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134358.wo27IcFSw-eTYD8ryu0L4pxISHZGrgVUCdKvXModqxU@z>

Fix the fetchFromGitHub source hash: the previous value was the SHA-256
of the raw tarball, not the unpacked NAR hash fetchFromGitHub hashes,
so a fresh build would fail with a hash mismatch.
---
 pkgs/by-name/gr/gronx/Cargo.lock  | 2 +-
 pkgs/by-name/gr/gronx/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gronx/Cargo.lock b/pkgs/by-name/gr/gronx/Cargo.lock
index c3754f30009c..01e4260e8f47 100644
--- a/pkgs/by-name/gr/gronx/Cargo.lock
+++ b/pkgs/by-name/gr/gronx/Cargo.lock
@@ -199,7 +199,7 @@ dependencies = [
 
 [[package]]
 name = "gronx"
-version = "0.4.4"
+version = "0.4.5"
 dependencies = [
  "clap",
  "clap_complete",
diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index 4751380b02d5..08abe2d28a4e 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gronx";
-  version = "0.4.4";
+  version = "0.4.5";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GabrielMatozo";
     repo = "gronx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qkXzzd2Bz6bz45BAzJzsqbf5OIaWAHy83excWoojS98=";
+    hash = "sha256-5gqvvSZ4TI5lcodXy2wYAFeTPUCmQosh7vrw2dmOMvs=";
   };
 
   cargoLock.lockFile = ./Cargo.lock;
