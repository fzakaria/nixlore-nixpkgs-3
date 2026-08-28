From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] symfony-cli: fix cross compilation
Date: Fri, 28 Aug 2026 20:55:09 +0000
Message-ID: <557507.patch.f1b180cffcec@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/f1b180cffceccb4bd5254f979d1df0d1124a2d45
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205509.Creqa18wju2Fob3zjofqvlgUXYyoie38Hvl5bK651tc@z>

---
 pkgs/by-name/sy/symfony-cli/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/symfony-cli/package.nix b/pkgs/by-name/sy/symfony-cli/package.nix
index 7b59c9db853d..277d1fd777f0 100644
--- a/pkgs/by-name/sy/symfony-cli/package.nix
+++ b/pkgs/by-name/sy/symfony-cli/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  stdenv,
   nix-update-script,
   testers,
   symfony-cli,
@@ -38,9 +39,10 @@ buildGoModule (finalAttrs: {
     ldflags+=("-X main.buildDate=$(cat SOURCE_DATE)")
   '';
 
-  buildInputs = [ makeBinaryWrapper ];
-
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
 
   postInstall = ''
     mkdir $out/libexec
@@ -48,7 +50,8 @@ buildGoModule (finalAttrs: {
 
     makeBinaryWrapper $out/libexec/symfony $out/bin/symfony \
       --prefix PATH : ${lib.makeBinPath [ nssTools ]}
-
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd symfony \
       --bash <($out/bin/symfony completion bash) \
       --fish <($out/bin/symfony completion fish) \
