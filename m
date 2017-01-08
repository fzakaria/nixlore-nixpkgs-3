From: "Jay Mundrawala" <jdmundrawala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Run patchelf rustdoc
Date: Sun, 08 Jan 2017 01:25:44 +0000
Message-ID: <21746.patch.8b8008cad9a1@nixpkgs.nixlore.dev>
In-Reply-To: <21746@nixpkgs.nixlore.dev>
References: <21746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21746/commits/8b8008cad9a1852d3bbcdc90501e0ebd5550c7e9
X-GitHub-Login: jaym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo seems to run rustdoc and produces an annoying error when
it tries to run.
---
 pkgs/development/compilers/rust/nightlyBin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/rust/nightlyBin.nix b/pkgs/development/compilers/rust/nightlyBin.nix
index 6f7cca9aff22..bac35c790d03 100644
--- a/pkgs/development/compilers/rust/nightlyBin.nix
+++ b/pkgs/development/compilers/rust/nightlyBin.nix
@@ -49,6 +49,9 @@ rec {
         patchelf \
           --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
           "$out/bin/rustc"
+        patchelf \
+          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+          "$out/bin/rustdoc"
       ''}
     '';
 
