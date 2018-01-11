From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv: make knownVulnerabilities a known meta-type
Date: Thu, 11 Jan 2018 12:23:19 +0000
Message-ID: <33740.patch.c7ebec31a569@nixpkgs.nixlore.dev>
In-Reply-To: <33740@nixpkgs.nixlore.dev>
References: <33740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33740/commits/c7ebec31a569b2546c8b1e4c6957c1d3268918bb
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae9a7c4969c70950f7c92ba487069ca5091ecca2)
---
 pkgs/stdenv/generic/check-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 65b734a0f959..bddec41ae522 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -153,6 +153,7 @@ let
     broken = bool;
 
     # Weirder stuff that doesn't appear in the documentation?
+    knownVulnerabilities = listOf str;
     version = str;
     tag = str;
     updateWalker = bool;
