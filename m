From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] cosmic-settings-daemon: remove unused dependencies
Date: Mon, 14 Dec 2026 17:54:40 +0000
Message-ID: <602412.patch.816b6b454439@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/816b6b45443927c25cf926fd72740dda11151dc3
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like many other crates `cosmic-settings-daemon` has undergone the
`openssl` -> `aws-lc` change.
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 1158be21aac2..ba6f0e9e7fa7 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -8,14 +8,12 @@
   adw-gtk3,
   aws-lc,
   pkg-config,
-  libpulseaudio,
   pipewire,
   libinput,
   udev,
   libxkbcommon,
-  wayland,
   zstd,
-  openssl,
+  wayland,
   nixosTests,
   nix-update-script,
 }:
@@ -52,12 +50,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     aws-lc
     libinput
-    libpulseaudio
-    openssl
     udev
     pipewire
     libxkbcommon
-    wayland
     zstd
   ];
 
@@ -77,8 +72,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/cosmic-settings-daemon \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
-          wayland
           libxkbcommon
+          wayland
         ]
       }
   '';
