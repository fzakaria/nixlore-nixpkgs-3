From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] wsl-open: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:34:42 +0000
Message-ID: <605540.patch.68f6bf35d104@nixpkgs.nixlore.dev>
In-Reply-To: <605540@nixpkgs.nixlore.dev>
References: <605540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605540/commits/68f6bf35d104d0e80682c729857ffcd6864de9c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ws/wsl-open/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ws/wsl-open/package.nix b/pkgs/by-name/ws/wsl-open/package.nix
index 12a5e4ead602..86f2b927404b 100644
--- a/pkgs/by-name/ws/wsl-open/package.nix
+++ b/pkgs/by-name/ws/wsl-open/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   installShellFiles,
 }:
 
@@ -16,8 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-amqkDXdgIqGjRZMkltwco0UAI++G0RY/MxLXwtlxogE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
+  # Shebang of wsl-open
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     install -m0755 -D wsl-open.sh $out/bin/wsl-open
     installManPage wsl-open.1
