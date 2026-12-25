From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake-format: fix build
Date: Fri, 25 Dec 2026 16:26:20 +0000
Message-ID: <607284.patch.e37421bacb6a@nixpkgs.nixlore.dev>
In-Reply-To: <607284@nixpkgs.nixlore.dev>
References: <607284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607284/commits/e37421bacb6a41fe55f6dd050b581a4c96400917
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake-format/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
index c54ab8ddb4e5..8e816f3bf0da 100644
--- a/pkgs/by-name/cm/cmake-format/package.nix
+++ b/pkgs/by-name/cm/cmake-format/package.nix
@@ -5,15 +5,14 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "cmake-format";
+  pname = "cmakelang";
   version = "0.6.13";
   # The source distribution does not build because of missing files.
   format = "wheel";
 
   src = fetchPypi {
-    inherit (finalAttrs) version;
+    inherit (finalAttrs) pname version;
     format = "wheel";
-    pname = "cmakelang";
     sha256 = "0kmggnfbv6bba75l3zfzqwk0swi90brjka307m2kcz2w35kr8jvn";
   };
 
