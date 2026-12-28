From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvaf: pin to llvmPackages_22
Date: Mon, 28 Dec 2026 17:02:20 +0000
Message-ID: <608581.patch.686d3c109c1d@nixpkgs.nixlore.dev>
In-Reply-To: <608581@nixpkgs.nixlore.dev>
References: <608581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608581/commits/686d3c109c1d3d07bd94f8b80eab1be294a355dd
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/op/openvaf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvaf/package.nix b/pkgs/by-name/op/openvaf/package.nix
index 5eed8cc47f9f..82801879b972 100644
--- a/pkgs/by-name/op/openvaf/package.nix
+++ b/pkgs/by-name/op/openvaf/package.nix
@@ -3,9 +3,12 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
-  llvmPackages,
+  llvmPackages_22,
 }:
 
+let
+  llvmPackages = llvmPackages_22;
+in
 rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (finalAttrs: {
   pname = "openvaf";
   version = "24.0.2";
