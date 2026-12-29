From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: restore devenv and cachix as channel blockers
Date: Tue, 29 Dec 2026 23:07:29 +0000
Message-ID: <609195.patch.c74fa47b32bc@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195/commits/c74fa47b32bcf71efc8117658b3f1c7afb2f19e7
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/pull/588573
Refs: https://github.com/NixOS/nixpkgs/issues/606560
Refs: https://github.com/NixOS/nixpkgs/pull/607650
Assisted-by: Codex (GPT-6)
---
 pkgs/top-level/release.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 93f48d0ca2d7..db658408cb61 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -143,6 +143,8 @@ let
         (onSupported "stdenv")
         (onSupported "nix")
         (onSupported "git")
+        (onSupported "cachix")
+        (onSupported "devenv")
 
         # Depends on packages that need to be built on Linux
         (onSupportedDarwin "darwin.linux-builder")
