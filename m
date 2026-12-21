From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] theano: set __structuredAttrs, strictDeps
Date: Mon, 21 Dec 2026 21:34:18 +0000
Message-ID: <605724.patch.1b2a265e5c83@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/1b2a265e5c83a5705f19c31d9f5361c5bb70ed31
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theano/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/th/theano/package.nix b/pkgs/by-name/th/theano/package.nix
index 2d474a958b0c..74a9a1e133d1 100644
--- a/pkgs/by-name/th/theano/package.nix
+++ b/pkgs/by-name/th/theano/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "theano";
   version = "2.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://github.com/akryukov/theano/releases/download/v${finalAttrs.version}/theano-${finalAttrs.version}.otf.zip";
     stripRoot = false;
