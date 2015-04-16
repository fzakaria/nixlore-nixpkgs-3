From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs-boot doesn't build due to broken submodule ref.
Date: Thu, 16 Apr 2015 08:31:55 +0000
Message-ID: <7410.patch.620dcad2d421@nixpkgs.nixlore.dev>
In-Reply-To: <7410@nixpkgs.nixlore.dev>
References: <7410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7410/commits/620dcad2d421a2797013108548a5dcec4f79d049
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index e9f036425894..62317c074eae 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -45,8 +45,8 @@ let
   libDir = "share/ghcjs/${ghcArch}-${version}-${ghc.version}/ghcjs";
   ghcjsBoot = fetchgit {
     url = git://github.com/ghcjs/ghcjs-boot.git;
-    rev = "8cd6144870470258fb037b3e04a0a2a98c2b6551"; # 7.10 branch
-    sha256 = "16cbncx179n5khf8hkj9r221wf73rc8isffk8rv3n9psshv1jiji";
+    rev = "8bf1a2c665d42a66354f17220c7dfb1c8b44c0ea"; # 7.10 branch
+    sha256 = "18bm6sfa9c9kwsmv3lz6j27ng6jl0ck3ifgqbwwa8myfy7fw4il7";
     fetchSubmodules = true;
   };
   shims = fetchgit {
