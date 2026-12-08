From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chiaki: fix build with the wrapped nanopb generator
Date: Tue, 08 Dec 2026 19:19:00 +0000
Message-ID: <599542.patch.9d71eb56ed9a@nixpkgs.nixlore.dev>
In-Reply-To: <599542@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542/commits/9d71eb56ed9ae17fc99553a799b2b7fd0ba8f231
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208191900.zYy6UHZG7SDGPiI9q6zvy8Idi7RopBxm21yjIsGieX8@z>

Assisted-by: Claude Code (claude-opus-5-5)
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
