From: "arch-fan" <juanserracines@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: add libstdc++ for Minecraft 26.1
Date: Mon, 28 Dec 2026 07:40:28 +0000
Message-ID: <608377.patch.915206d1c5b2@nixpkgs.nixlore.dev>
In-Reply-To: <608377@nixpkgs.nixlore.dev>
References: <608377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608377/commits/915206d1c5b2eb6ad95dee8671c9a7c26a0e6193
X-GitHub-Login: arch-fan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/hm/hmcl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index d746b0c5f03d..079892e6f809 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -163,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     alsa-lib
     gtk3
+    (lib.getLib stdenv.cc.cc) # OpenAL bundled with Minecraft 26.1
   ];
 
   installPhase = ''
