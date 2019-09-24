From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-1.12: trying to fix build on i686
Date: Tue, 24 Sep 2019 15:13:10 +0000
Message-ID: <69359.patch.d9f4c0e3bff7@nixpkgs.nixlore.dev>
In-Reply-To: <69359@nixpkgs.nixlore.dev>
References: <69359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69359/commits/d9f4c0e3bff74549e4507b1c49b0e433a148306b
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a flakey test for GC that fails on hydra
and is hard to reproduce. This upstream fix looks like it might
be addressing this issue.

I was unable to reproduce the issue locally, so this is a WIP
to test on hydra.
---
 pkgs/development/compilers/go/1.12.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
index 817f3ab324d6..6f7144d12143 100644
--- a/pkgs/development/compilers/go/1.12.nix
+++ b/pkgs/development/compilers/go/1.12.nix
@@ -137,6 +137,12 @@ stdenv.mkDerivation rec {
     ./skip-nohup-tests.patch
     # breaks under load: https://github.com/golang/go/issues/25628
     ./skip-test-extra-files-on-386.patch
+    # fixes gc_test.go, which was problematic on hydra for at least i686.
+    # see issues referenced in the patch itself.
+    (fetchurl {
+      url = "https://github.com/golang/go/commit/aae0b5b0b26bf4fd26cad0111535d703691a9083.patch";
+      sha256 = "0s9i2sv5mr9cgmz7c1yqw7ry0vx940l296vnrlci39v6n520c1vh";
+    })
   ];
 
   postPatch = ''
