From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] irori-unwrapped: use umu-launcher on all Linux platforms
Date: Sun, 20 Dec 2026 20:18:34 +0000
Message-ID: <605185.patch.35efe2f4ccdb@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/35efe2f4ccdb1fd6a393f634ba2e77e0beb7defc
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 96738db338e1..f402c1d7245c 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -186,13 +186,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
               grim # screenshots
               pciutils # system info
               pulseaudio # volume controls (pactl)
+              umu-launcher # Proton games
               vulkan-tools # system info
               xdg-utils # opening links, irori:// and nxm:// handlers
               zenity # winetricks
             ]
-            ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-              umu-launcher # Proton games
-            ]
           )
         }
     ''
@@ -221,8 +219,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Native game launcher for Epic, GOG, Amazon, itch.io, Steam and emulators";
     longDescription = ''
-      On x86_64-linux, use the `irori` package, which runs Irori inside the Steam runtime.
-      On aarch64-linux, use `irori-unwrapped`. Irori downloads arm64 Proton builds with FEX
+      On Linux, use the `irori` package, which runs Irori inside the Steam runtime.
+      On aarch64-linux, Irori downloads arm64 Proton builds with FEX
       built in, so Windows games need no extra setup. x86 programs need an x86 emulator
       registered through binfmt_misc, such as `boot.binfmt.emulatedSystems = [ "x86_64-linux" ];`
       for qemu-user, or FEX or Box64 via `boot.binfmt.registrations`.
