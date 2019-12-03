From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal.buildCrystalPackage: add checkPhase
Date: Tue, 03 Dec 2019 15:48:23 +0000
Message-ID: <74919.patch.c8ff09f89e88@nixpkgs.nixlore.dev>
In-Reply-To: <74919@nixpkgs.nixlore.dev>
References: <74919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74919/commits/c8ff09f89e8812ace28604fda03a4cfe4165d921
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crystal spec` is the way to run tests in Crystal.
`doCheck` is being enabled by default.
---
 pkgs/development/compilers/crystal/build-package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 8ffa89a11b4a..b62d33dab830 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -38,6 +38,14 @@ in stdenv.mkDerivation (mkDerivationArgs // {
     runHook postBuild
   '';
 
+  doCheck = args.doCheck or true;
+
+  checkPhase = args.checkPhase or ''
+    runHook preCheck
+    crystal spec
+    runHook postCheck
+  '';
+
   installPhase = args.installPhase or ''
     runHook preInstall
     mkdir -p "$out/bin"
