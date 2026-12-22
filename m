From: "Geraldo Ribeiro" <geraldolsribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] microci: format package with nixfmt
Date: Tue, 22 Dec 2026 14:17:47 +0000
Message-ID: <605992.patch.421c634fe699@nixpkgs.nixlore.dev>
In-Reply-To: <605992@nixpkgs.nixlore.dev>
References: <605992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605992/commits/421c634fe699d60f028d71677fedc9725512ecb7
X-GitHub-Login: geraldolsribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microci/package.nix | 48 +++++++++++++++++------------
 1 file changed, 28 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/mi/microci/package.nix b/pkgs/by-name/mi/microci/package.nix
index f96463cf0de8..63ec6e868dc3 100644
--- a/pkgs/by-name/mi/microci/package.nix
+++ b/pkgs/by-name/mi/microci/package.nix
@@ -1,22 +1,22 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gnumake
-, xxd
-, yq-go
-, makeWrapper
-, yaml-cpp
-, openssl
-, zstd
-, zlib
-, cryptopp
-, spdlog
-, fmt
-, jq
-, curl
-, openssh
-, docker
-,
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gnumake,
+  xxd,
+  yq-go,
+  makeWrapper,
+  yaml-cpp,
+  openssl,
+  zstd,
+  zlib,
+  cryptopp,
+  spdlog,
+  fmt,
+  jq,
+  curl,
+  openssh,
+  docker,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -67,7 +67,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     install -Dm755 bin/microCI $out/bin/microCI
     wrapProgram $out/bin/microCI \
-      --prefix PATH : ${lib.makeBinPath [ jq yq-go curl openssh docker ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jq
+          yq-go
+          curl
+          openssh
+          docker
+        ]
+      }
     runHook postInstall
   '';
 
