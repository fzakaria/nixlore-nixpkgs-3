From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pulumi-bin: add passthru.updateScript
Date: Mon, 07 Sep 2026 15:06:21 +0000
Message-ID: <560914.patch.c209d3b81bf5@nixpkgs.nixlore.dev>
In-Reply-To: <560914@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914/commits/c209d3b81bf5cc5a8fd3726446ddb191ca2e8f22
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that r-ryantm can keep the package up to date.

Assisted-by: Claude Code (Claude Fable 5.1, Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/pu/pulumi-bin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pu/pulumi-bin/package.nix b/pkgs/by-name/pu/pulumi-bin/package.nix
index fa5950c5aa65..462755d901a4 100644
--- a/pkgs/by-name/pu/pulumi-bin/package.nix
+++ b/pkgs/by-name/pu/pulumi-bin/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation {
   ];
   buildInputs = [ stdenv.cc.cc.libgcc or null ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://pulumi.io/";
     description = "Pulumi is a cloud development platform that makes creating cloud programs easy and productive";
