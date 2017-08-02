From: "tjikini" <ildrenchay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustNightlyBin: 2017-06-26 -> 2017-08-02, use xz-compressed package
Date: Wed, 02 Aug 2017 08:53:32 +0000
Message-ID: <27868.patch.125c1de22746@nixpkgs.nixlore.dev>
In-Reply-To: <27868@nixpkgs.nixlore.dev>
References: <27868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27868/commits/125c1de22746334d7d8caa126ea81e0098d68a09
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/nightlyBin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/nightlyBin.nix b/pkgs/development/compilers/rust/nightlyBin.nix
index af06835c5def..d4c928db4970 100644
--- a/pkgs/development/compilers/rust/nightlyBin.nix
+++ b/pkgs/development/compilers/rust/nightlyBin.nix
@@ -7,15 +7,15 @@ let
 
   bootstrapHash =
     if stdenv.system == "x86_64-linux"
-    then "0svlm4bxsdhdn4jsv46f278kid23a9w978q2137qrba4xnyb06kf"
+    then "0x3mjq7xrjvfa28fjgd7ywmmm0yhj54cr09iimqazg7sfc9vq81k"
     else throw "missing bootstrap hash for platform ${stdenv.system}";
 
   src = fetchurl {
-     url = "https://static.rust-lang.org/dist/${version}/rust-nightly-${platform}.tar.gz";
+     url = "https://static.rust-lang.org/dist/${version}/rust-nightly-${platform}.tar.xz";
      sha256 = bootstrapHash;
   };
 
-  version = "2017-06-26";
+  version = "2017-08-02";
 in import ./binaryBuild.nix
   { inherit stdenv fetchurl makeWrapper cacert zlib buildRustPackage curl;
     inherit version src platform;
