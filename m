From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonzo: 0.4.3 -> 0.5.1
Date: Fri, 18 Dec 2026 10:20:44 +0000
Message-ID: <604137.patch.6577c469db70@nixpkgs.nixlore.dev>
In-Reply-To: <604137@nixpkgs.nixlore.dev>
References: <604137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604137/commits/6577c469db70277da652ca1b18014531f8a3c00c
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonzo/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix
index c1badba6d00c..8847c863bfb9 100644
--- a/pkgs/by-name/go/gonzo/package.nix
+++ b/pkgs/by-name/go/gonzo/package.nix
@@ -1,24 +1,27 @@
 {
   lib,
+  stdenv,
   go,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
   nix-update-script,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gonzo";
-  version = "0.4.3";
+  version = "0.5.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "control-theory";
     repo = "gonzo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YbKn3rvWTqdUzqegnIkPJRwllXv9BtbGXlss6nceiZw=";
+    hash = "sha256-yFDLO648g9RjWlzhkPEkwKbGLgRr+t5OTjw5uJlUL3k=";
   };
 
-  vendorHash = "sha256-8ATB57qiEc6ANBrt1mbqtsFQlIO9p3b4qdZX2ua7EMY=";
+  vendorHash = "sha256-KYVOQC6NkY19jbuywCqi9nvbce6YwY3R6TF+jyhi/vQ=";
 
   ldflags = [
     "-s"
@@ -29,6 +32,15 @@ buildGoModule (finalAttrs: {
     "-X=main.goVersion=${lib.getVersion go}"
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gonzo \
+      --bash <($out/bin/gonzo completion bash) \
+      --fish <($out/bin/gonzo completion fish) \
+      --zsh <($out/bin/gonzo completion zsh)
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   doInstallCheck = true;
