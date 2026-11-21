From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] sway-unwrapped: disable -Werror
Date: Sat, 21 Nov 2026 12:31:53 +0000
Message-ID: <591265.patch.0fa6915cbfa1@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0fa6915cbfa1efe0cb64a29aebdf5b3b491b12c4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index c2828dae1751..2a863ad278c4 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags =
     let
-      inherit (lib.strings) mesonEnable mesonOption;
+      inherit (lib.strings) mesonBool mesonEnable mesonOption;
 
       # The "sd-bus-provider" meson option does not include a "none" option,
       # but it is silently ignored iff "-Dtray=disabled".  We use "basu"
@@ -129,6 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       (mesonOption "sd-bus-provider" sd-bus-provider)
       (mesonEnable "tray" finalAttrs.trayEnabled)
+      (mesonBool "werror" false)
     ];
 
   passthru.tests.basic = nixosTests.sway;
