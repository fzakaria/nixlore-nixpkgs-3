From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nanomsg: add updateScript
Date: Mon, 14 Dec 2026 06:13:50 +0000
Message-ID: <602205.patch.f40fb62e9315@nixpkgs.nixlore.dev>
In-Reply-To: <602205@nixpkgs.nixlore.dev>
References: <602205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602205/commits/f40fb62e9315017d65856f1e060d5b8a10d99647
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 1e65c4bb15ee14fd11335e8b4c70f51991dd438c)
---
 pkgs/by-name/na/nanomsg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/nanomsg/package.nix b/pkgs/by-name/na/nanomsg/package.nix
index 7b756f847b33..b49d76df1a64 100644
--- a/pkgs/by-name/na/nanomsg/package.nix
+++ b/pkgs/by-name/na/nanomsg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   cmake,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Socket library that provides several common communication patterns";
     homepage = "https://nanomsg.org/";
