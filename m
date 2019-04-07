From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] rust: set PKG_CONFIG_ALLOW_CROSS conditionally in buildRustPackage
Date: Sun, 07 Apr 2019 06:35:21 +0000
Message-ID: <59098.patch.f93470d7a318@nixpkgs.nixlore.dev>
In-Reply-To: <59098@nixpkgs.nixlore.dev>
References: <59098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59098/commits/f93470d7a318d91740120e45f8cc6455bc7c56ef
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 028390640d10..2579c97b99e8 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -56,6 +56,9 @@ in stdenv.mkDerivation (args // {
 
   patches = cargoPatches ++ patches;
 
+  PKG_CONFIG_ALLOW_CROSS =
+    if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
+
   postUnpack = ''
     eval "$cargoDepsHook"
 
