From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todds: mark aarch64-linux as broken
Date: Mon, 14 Dec 2026 17:00:38 +0000
Message-ID: <602396.patch.3d82797ef3d8@nixpkgs.nixlore.dev>
In-Reply-To: <602396@nixpkgs.nixlore.dev>
References: <602396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602396/commits/3d82797ef3d8b63e5ed44ecd3060fb6e1a77721a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34ad60e50d47f120ae3e075ea20041897afec46a)
---
 pkgs/by-name/to/todds/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
index 05d90549f37c..efb6f5bee3da 100644
--- a/pkgs/by-name/to/todds/package.nix
+++ b/pkgs/by-name/to/todds/package.nix
@@ -80,5 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "todds";
     platforms = lib.platforms.linux;
+    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
