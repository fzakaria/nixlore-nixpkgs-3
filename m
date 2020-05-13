From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] enlightenment.efl: enable connman network backend
Date: Wed, 13 May 2020 18:55:27 +0000
Message-ID: <87757.patch.7bb9ae7be7e4@nixpkgs.nixlore.dev>
In-Reply-To: <87757@nixpkgs.nixlore.dev>
References: <87757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87757/commits/7bb9ae7be7e4c8e6f43e0af3bb8e5ff18f4be6da
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default is none.
---
 pkgs/desktops/enlightenment/efl.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/enlightenment/efl.nix b/pkgs/desktops/enlightenment/efl.nix
index 07443cfd7815..78f8f3966ed5 100644
--- a/pkgs/desktops/enlightenment/efl.nix
+++ b/pkgs/desktops/enlightenment/efl.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation rec {
     "-D ecore-imf-loaders-disabler=ibus,scim" # ibus is disalbed by default, scim is not availabe in nixpkgs
     "-D embedded-lz4=false"
     "-D fb=true"
+    "-D network-backend=connman"
     "-D sdl=true"
   ];
 
