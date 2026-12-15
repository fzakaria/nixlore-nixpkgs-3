From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chiaki: fix build with the wrapped nanopb generator
Date: Tue, 15 Dec 2026 17:46:40 +0000
Message-ID: <602878.patch.8419283ffa8b@nixpkgs.nixlore.dev>
In-Reply-To: <602878@nixpkgs.nixlore.dev>
References: <602878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602878/commits/8419283ffa8ba4f681b81a0bd36dcec1eed9e1fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 9d71eb56ed9ae17fc99553a799b2b7fd0ba8f231)
---
 pkgs/by-name/ch/chiaki/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ch/chiaki/package.nix b/pkgs/by-name/ch/chiaki/package.nix
index c654d1707bcd..b3096b0a3788 100644
--- a/pkgs/by-name/ch/chiaki/package.nix
+++ b/pkgs/by-name/ch/chiaki/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GYhbq3QCyykMu5K1ITJ+XqNU593Gn3eBTM9coKmh/Vk=";
   };
 
+  # Run nanopb's wrapped generator directly: it brings its own Python
+  postPatch = ''
+    substituteInPlace lib/protobuf/CMakeLists.txt \
+      --replace-fail '"''${Python_EXECUTABLE}" "''${NANOPB_GENERATOR_PY}"' '"''${NANOPB_GENERATOR_PY}"'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -47,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtmacextras
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "CHIAKI_USE_SYSTEM_NANOPB" true)
+  ];
+
   doCheck = true;
 
   installCheckPhase = "$out/bin/chiaki --help";
