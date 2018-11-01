From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy: 1.3.0 -> 1.8.0
Date: Thu, 01 Nov 2018 03:20:39 +0000
Message-ID: <49576.patch.be0b92058b80@nixpkgs.nixlore.dev>
In-Reply-To: <49576@nixpkgs.nixlore.dev>
References: <49576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49576/commits/be0b92058b805ce2e32dc81be881c694163fdf96
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/envoy/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix         | 4 +---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
index 83af542b8ad4..5f54ef7b6c01 100644
--- a/pkgs/tools/networking/envoy/default.nix
+++ b/pkgs/tools/networking/envoy/default.nix
@@ -216,13 +216,13 @@ in
 
 stdenv.mkDerivation rec {
   name = "envoy-${version}";
-  version = "1.3.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "lyft";
     repo = "envoy";
     rev = "v${version}";
-    sha256 = "0j1c9lyvncyhiq3kyhx91ckcjd2h68x56js7xb6ni6bzxinv6zb6";
+    sha256 = "1j8dms27ssf3cc5g0gg8c1i459mg0sj7gvkan84rrfhsiyqxwb2c";
   };
 
   nativeBuildInputs = [
@@ -231,7 +231,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = allDeps;
 
-  patches = [ ./nixos.patch ];
+  # patches = [ ./nixos.patch ];
 
   hardeningDisable = [ "all" ];
   dontPatchELF = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 477a3c84e735..e3fdb6b8bcef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2445,9 +2445,7 @@ with pkgs;
 
   entr = callPackage ../tools/misc/entr { };
 
-  envoy = callPackage ../tools/networking/envoy {
-    bazel = bazel_0_4;
-  };
+  envoy = callPackage ../tools/networking/envoy { };
 
   eot_utilities = callPackage ../tools/misc/eot-utilities { };
 
