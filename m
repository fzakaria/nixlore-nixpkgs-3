From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] bazel-watcher: python -> python2
Date: Sat, 11 Jan 2020 23:13:06 +0000
Message-ID: <77535.patch.b70bd27e9161@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/b70bd27e9161b73b3bc4b83f0ea2d15c6aa0696b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/bazel-watcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
index 62ecc47b17bd..13abb477a13c 100644
--- a/pkgs/development/tools/bazel-watcher/default.nix
+++ b/pkgs/development/tools/bazel-watcher/default.nix
@@ -3,7 +3,7 @@
 , fetchpatch
 , git
 , go
-, python
+, python2
 , stdenv
 }:
 
@@ -33,7 +33,7 @@ buildBazelPackage rec {
     sha256 = "17z4nqqsdrainbh8fmhf6sgrxwf7aknadmn94z1yqpxa7kb9x33v";
   };
 
-  nativeBuildInputs = [ go git python ];
+  nativeBuildInputs = [ go git python2 ];
 
   bazelTarget = "//ibazel";
 
