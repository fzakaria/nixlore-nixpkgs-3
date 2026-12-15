From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sway-unwrapped: disable -Werror
Date: Tue, 15 Dec 2026 11:22:38 +0000
Message-ID: <602730.patch.0fa6915cbfa1@nixpkgs.nixlore.dev>
In-Reply-To: <602730@nixpkgs.nixlore.dev>
References: <602730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602730/commits/0fa6915cbfa1efe0cb64a29aebdf5b3b491b12c4
X-GitHub-Login: K900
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
