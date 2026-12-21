From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sshoogr: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:06:47 +0000
Message-ID: <605557.patch.ad587dc115b5@nixpkgs.nixlore.dev>
In-Reply-To: <605557@nixpkgs.nixlore.dev>
References: <605557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605557/commits/ad587dc115b59bcc194e94b0ab763eebfcdd4d95
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ss/sshoogr/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ss/sshoogr/package.nix b/pkgs/by-name/ss/sshoogr/package.nix
index f53ebfd7e1a2..d826a6ea67ee 100644
--- a/pkgs/by-name/ss/sshoogr/package.nix
+++ b/pkgs/by-name/ss/sshoogr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   jdk,
   makeWrapper,
 }:
@@ -15,8 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "134qlx90y82g1rfxhyn12z9r2imm1l3fz09hrrn3pgcdcq5jz2s1";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of the wrapped sshoogr
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     rm bin/sshoogr.bat
     cp -r . $out
