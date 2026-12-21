From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixbit: add optional Kwi embedded terminal
Date: Mon, 21 Dec 2026 07:47:31 +0000
Message-ID: <605372.patch.77cd3fdcb687@nixpkgs.nixlore.dev>
In-Reply-To: <605372@nixpkgs.nixlore.dev>
References: <605372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605372/commits/77cd3fdcb68779c66e377a85400fc05fec6a8d37
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 pkgs/by-name/ni/nixbit/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
index 7def184b4748..e170d767ac80 100644
--- a/pkgs/by-name/ni/nixbit/package.nix
+++ b/pkgs/by-name/ni/nixbit/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   installShellFiles,
   kdePackages,
+  kwi,
   lib,
   libgit2,
   ninja,
@@ -10,6 +11,8 @@
   qt6,
   stdenv,
   xvfb-run,
+
+  withKwi ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,15 +37,19 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ xvfb-run ];
 
   buildInputs = [
+    kdePackages.breeze-icons
     kdePackages.kconfig
     kdePackages.kcoreaddons
     kdePackages.ki18n
     kdePackages.kirigami
+    kdePackages.qqc2-desktop-style
     libgit2
     qt6.qtbase
     qt6.qtdeclarative
+    qt6.qtsvg
     qt6.qtwayland
-  ];
+  ]
+  ++ lib.optional withKwi kwi;
 
   # Install shell completion on Linux (with xvfb-run)
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
