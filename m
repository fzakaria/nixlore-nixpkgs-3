From: "Lefteris Kritikos" <lefteris.kritikos@habito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-buildtools: 0.22.0 -> 0.26.0
Date: Thu, 27 Jun 2019 13:40:41 +0000
Message-ID: <63856.patch.1d595fbb492e@nixpkgs.nixlore.dev>
In-Reply-To: <63856@nixpkgs.nixlore.dev>
References: <63856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63856/commits/1d595fbb492e6109c89cde0c1e1b1aa7a4225d53
X-GitHub-Login: u-quark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/buildtools/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/buildtools/default.nix b/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
index 2e8f806d53aa..b97a6f6defa0 100644
--- a/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
@@ -2,15 +2,15 @@
 
 buildGoPackage rec {
   name = "bazel-buildtools-${version}";
-  version = "0.22.0";
+  version = "0.26.0";
 
   goPackagePath = "github.com/bazelbuild/buildtools";
 
   src = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "buildtools";
-    rev = "55b64c3d2ddfb57f06477c1d94ef477419c96bd6";
-    sha256 = "0n6q8pkgy3vvmwyrxvkmjfbcxc31i31czg2bjdzq7awwrr4fdbwy";
+    rev = "${version}";
+    sha256 = "12dhhsnwp1r5w8x593d5fpgdlyikmnppa3mfkq1ynx3ax6szybcf";
   };
 
   goDeps = ./deps.nix;
