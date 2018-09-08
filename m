From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fetchcargo: Fix cargo-vendor-normalise for darwin
Date: Sat, 08 Sep 2018 12:40:26 +0000
Message-ID: <46362.patch.50578abfc5e4@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362/commits/50578abfc5e42b47247c486bf845c310c2299d8d
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetchcargo.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index eb51e5c4ff9a..9e77f8817b24 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -2,8 +2,11 @@
 let cargo-vendor-normalise = stdenv.mkDerivation {
   name = "cargo-vendor-normalise";
   src = ./cargo-vendor-normalise.py;
+  nativeBuildInputs = [ python3.pkgs.wrapPython ];
   unpackPhase = ":";
   installPhase = "install -D $src $out/bin/cargo-vendor-normalise";
+  pythonPath = [ python3.pkgs.toml ];
+  postFixup = "wrapPythonPrograms";
   doInstallCheck = true;
   installCheckPhase = ''
     # check that ./fetchcargo-default-config.toml is a fix point
@@ -11,7 +14,6 @@ let cargo-vendor-normalise = stdenv.mkDerivation {
     < $reference $out/bin/cargo-vendor-normalise > test;
     cmp test $reference
   '';
-  buildInputs = [ (python3.withPackages(ps: [ ps.toml ])) ];
   preferLocalBuild = true;
 };
 in
