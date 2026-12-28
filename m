From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lux-cli: 0.55.10 -> 0.55.13
Date: Mon, 28 Dec 2026 20:02:12 +0000
Message-ID: <608637.patch.e43887bbafe6@nixpkgs.nixlore.dev>
In-Reply-To: <608637@nixpkgs.nixlore.dev>
References: <608637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608637/commits/e43887bbafe651384c9675e35b443423f7954bb8
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 533df3b20555..9801d27ed06c 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -6,7 +6,7 @@
   gpgme,
   installShellFiles,
   lib,
-  libgit2,
+  libgit2_2,
   libgpg-error,
   lua5_5,
   makeWrapper,
@@ -21,18 +21,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.55.10";
+  version = "0.55.13";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ae+qdsVDyP3+YKqX9zqgfuFsKHsXdMcaiGdHuo20Prw=";
+    hash = "sha256-1gkkezcyNS7UCmcjn7kGtych4HWXw4JJuqDtwwElhB4=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-8gzDKdJv+P08XacQYsXvXgosiyTOBPMAZSIvY/in/yo=";
+  cargoHash = "sha256-nIaswWvw6zb7bsrdqVZ4YzH10APEngwMYof5f//G5jQ=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     gnupg
     gpgme
-    libgit2
+    libgit2_2
     libgpg-error
     openssl
     zstd
