From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nix-du: drop incorrect reference to nixVersions.nix_2_34
Date: Wed, 30 Dec 2026 17:16:35 +0000
Message-ID: <609506.patch.8d4c7d3a09b0@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/8d4c7d3a09b0c8eb6e5458a89a767f9c6bbff439
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.34 was never actually used at all - but rather the nix attribute was always
the current stable (2.35 at the moment).
---
 pkgs/by-name/ni/nix-du/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-du/package.nix b/pkgs/by-name/ni/nix-du/package.nix
index 684b5f809384..0ac635d46e9d 100644
--- a/pkgs/by-name/ni/nix-du/package.nix
+++ b/pkgs/by-name/ni/nix-du/package.nix
@@ -2,8 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  nixVersions,
-  nix ? nixVersions.nix_2_34,
+  nix,
   graphviz,
   pkg-config,
 }:
