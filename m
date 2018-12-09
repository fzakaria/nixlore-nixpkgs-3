From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] llvm-manpages: fix build by removing references to $lib output
Date: Sun, 09 Dec 2018 05:05:24 +0000
Message-ID: <51771.patch.a379d9a656c3@nixpkgs.nixlore.dev>
In-Reply-To: <51771@nixpkgs.nixlore.dev>
References: <51771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51771/commits/a379d9a656c34f6d179920eff968f00e65e34ce7
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38699890d6622debd4a18ab1d557cb162f0edbf7)
---
 pkgs/development/compilers/llvm/7/llvm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
index ea0a520dbd67..053d0372507d 100644
--- a/pkgs/development/compilers/llvm/7/llvm.nix
+++ b/pkgs/development/compilers/llvm/7/llvm.nix
@@ -160,6 +160,9 @@ in stdenv.mkDerivation (rec {
     make -C docs install
   '';
 
+  postPatch = null;
+  postInstall = null;
+
   outputs = [ "out" ];
 
   doCheck = false;
