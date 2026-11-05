From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] texinfo: fix build platform perl shebang in load_txi_modules
Date: Thu, 05 Nov 2026 21:32:00 +0000
Message-ID: <583792.patch.e7bd0c69a651@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/e7bd0c69a651927987e5a48b475b85984c1650af
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

texinfo has grown another reference to build platform Perl, this time in
load_txi_modules. Add this file to the postFixup patching code.
---
 pkgs/development/tools/misc/texinfo/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index d010db80c808..5e2ad85f3c4c 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -135,7 +135,7 @@ stdenv.mkDerivation {
   doCheck = interactive && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isSunOS; # flaky
 
   postFixup = optionalString crossBuildTools ''
-    for f in "$out"/bin/{pod2texi,texi2any}; do
+    for f in "$out"/{bin/{pod2texi,texi2any},share/texi2any/load_txi_modules}; do
       substituteInPlace "$f" \
         --replace-fail ${buildPackages.perl}/bin/perl ${perl}/bin/perl
     done
