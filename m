From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: install agent skill
Date: Mon, 14 Dec 2026 12:26:38 +0000
Message-ID: <602303.patch.a73bac5943c8@nixpkgs.nixlore.dev>
In-Reply-To: <602303@nixpkgs.nixlore.dev>
References: <602303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602303/commits/a73bac5943c85ddef7026e98788ea85b232e709b
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prek/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 16f5ef9b6d26..452b43021b4e 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
+  installAgentSkills,
   pkg-config,
   aws-lc,
   versionCheckHook,
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    installAgentSkills
     pkg-config
   ];
 
