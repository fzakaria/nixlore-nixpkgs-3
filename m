From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchexec: 2.5.1 -> 2.10.0
Date: Sat, 28 Nov 2026 21:29:40 +0000
Message-ID: <594731.patch.510208758ba4@nixpkgs.nixlore.dev>
In-Reply-To: <594731@nixpkgs.nixlore.dev>
References: <594731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594731/commits/510208758ba43b1b41478cafb43257dde96f0cd8
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchexec/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
index 0bf91b22f52a..350edaf85d44 100644
--- a/pkgs/by-name/wa/watchexec/package.nix
+++ b/pkgs/by-name/wa/watchexec/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchexec";
-  version = "2.5.1";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "watchexec";
     repo = "watchexec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dobb+l24nL01od+KET3PGgDzFaYr1LPhkPrbpA3G6y4=";
+    hash = "sha256-gaFi5j5UmJzkNNR06yv9VAh1QPPsKTPXJhra8T1wgJ4=";
   };
 
-  cargoHash = "sha256-ZwF5nNI2ESwgaH129MhcJPlhtmxqwhhQ9W49u9bilRk=";
+  cargoHash = "sha256-mHzXhrJ0s62/CD/+XMmsczNN20X89oUEiQoxuKOy2Fg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -29,11 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
   };
 
-  checkFlags = [
-    "--skip=help"
-    "--skip=help_short"
-  ];
-
   postPatch = ''
     rm .cargo/config.toml
   '';
