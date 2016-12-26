From: "mingchuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: fix build in chroot environment
Date: Mon, 26 Dec 2016 17:28:34 +0000
Message-ID: <21428.patch.a0922271d37c@nixpkgs.nixlore.dev>
In-Reply-To: <21428@nixpkgs.nixlore.dev>
References: <21428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21428/commits/a0922271d37ce3ed3c2a6b48d6f284d185d07e26
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previous build failed on hydra because /usr/bin/env
do not exist in a chroot build environment.
---
 pkgs/development/compilers/crystal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index ed9907a283b5..5bb3b60d96d5 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -57,6 +57,9 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
+    # patch the script which launches the prebuilt compiler
+    substituteInPlace $(pwd)/crystal-${version}-1/bin/crystal --replace \
+      "/usr/bin/env bash" "${stdenv.shell}"
     ${fixPrebuiltBinary}
 
     cd crystal-${version}
