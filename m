From: "Geraldo Ribeiro" <geraldolsribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] microci: enable strict dependency handling
Date: Tue, 22 Dec 2026 14:17:46 +0000
Message-ID: <605992.patch.0645323c818c@nixpkgs.nixlore.dev>
In-Reply-To: <605992@nixpkgs.nixlore.dev>
References: <605992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605992/commits/0645323c818c306a35dd327fd7f1bbc7ebe7fdc4
X-GitHub-Login: geraldolsribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141746.S82J8gLPAiYvdoYAeHXWm6hBcXIo9t5eegoAK9Nr79M@z>

---
 pkgs/by-name/mi/microci/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/microci/package.nix b/pkgs/by-name/mi/microci/package.nix
index a56a82bff586..f96463cf0de8 100644
--- a/pkgs/by-name/mi/microci/package.nix
+++ b/pkgs/by-name/mi/microci/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   dontConfigure = true;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   buildPhase = ''
     runHook preBuild
