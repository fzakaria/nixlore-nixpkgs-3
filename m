From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.verilogae: fix build
Date: Tue, 29 Dec 2026 20:24:00 +0000
Message-ID: <609091.patch.6a4d4a52cc41@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/6a4d4a52cc4110b99f2b998dc5d6e7bd3b50b354
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/verilogae/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index b94dc0a15dc2..92645ca23277 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -8,12 +8,15 @@
   cargo,
   rustc,
   pkg-config,
-  llvmPackages,
+  llvmPackages_22,
   libxml2,
   ncurses,
   zlib,
 }:
-
+let
+  # pin to llvmPackages_22 because it errors with 23, https://hydra.nixos.org/build/358330535/log
+  llvmPackages = llvmPackages_22;
+in
 buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
   pname = "verilogae";
   version = "24.0.2mob-unstable-2026-12-02";
