From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] perlPackages.BC: expand incompatible-pointer-types allow to all compilers
Date: Sat, 12 Dec 2026 15:19:45 +0000
Message-ID: <601400.patch.bb24d7dc4a17@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/bb24d7dc4a176eaa2f74a3a331054ef540864547
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151945.OPr-3w6-It0pckqJRZTyj-dT2Hb8pbwm-MMhYniLk8c@z>

this warning is now triggering with clang 23, which will become the
default soon™. this is needed to fix the build on darwin.

we went looking around upstream and other distros for patches, but were
unable to find very much. hopefully allowing this is fine. it's been
fine on linux for a while, at least.
---
 pkgs/top-level/perl-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8133bd6a7e02..85528cc9b47b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2417,9 +2417,7 @@ with self;
       IPCRun
       Opcodes
     ];
-    env = lib.optionalAttrs stdenv.cc.isGNU {
-      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-    };
+    env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
     doCheck = false; # test fails
     meta = {
       description = "Perl compiler";
