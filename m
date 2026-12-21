From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: 1.26.2 -> 2.0.2
Date: Mon, 21 Dec 2026 16:39:07 +0000
Message-ID: <605610.patch.de26649f18f2@nixpkgs.nixlore.dev>
In-Reply-To: <605610@nixpkgs.nixlore.dev>
References: <605610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605610/commits/de26649f18f209ecf610faf9abcf83e310bd7776
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailspring/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index a017cb6ca462..65f143287a9e 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -19,13 +19,13 @@
   commandLineArgs ? "",
 }:
 let
-  version = "1.26.2";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "Foundry376";
     repo = "Mailspring";
     tag = version;
-    hash = "sha256-juSvarPaDtFU8CElFzFvgqck64CB1l/W+IC41bU3AtY=";
+    hash = "sha256-/bl8JZoC9n0pcaM7JrYgZgg3W5c33gOk8Ju50F9RO7c=";
     fetchSubmodules = true;
   };
 
@@ -41,7 +41,7 @@ let
     pname = "mailspring-app";
     inherit version src patches;
     postPatch = "cd app"; # we don't use sourceRoot so that we don't have to make the patch relative to it
-    npmDepsHash = "sha256-HxV91J+m5i47OhaqLbvQ/5YAGTCLcLIxTR4Zv0hyAks=";
+    npmDepsHash = "sha256-CJw/O+LHB6cZ8nw4iiJ1DvhRtaWJzZAZLcKKQUKtqo4=";
     dontNpmBuild = true;
     env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
@@ -67,7 +67,7 @@ buildNpmPackage (finalAttrs: {
   pname = "mailspring";
   inherit version src patches;
 
-  npmDepsHash = "sha256-XRyhz1hdiohotxHDDXtmLmUgGpdKqE8JQ1drZRKrtrQ=";
+  npmDepsHash = "sha256-KOWntZJqv2cLrCN8l6y1+DpfaqbL54BVIV52bsWK3KM=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
