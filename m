From: "Paul Colomiets" <paul@colomiets.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vim: Add `syntax on` and `set nocompatible` by default
Date: Sun, 29 Jun 2014 00:26:25 +0000
Message-ID: <3122.patch.4c788b9970e4@nixpkgs.nixlore.dev>
In-Reply-To: <3122@nixpkgs.nixlore.dev>
References: <3122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3122/commits/4c788b9970e411220d92865b4266ceb1d9f3fdbb
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its what everybody wants in 2014. They are enabled by default both in
ubuntu and archlinux.
---
 pkgs/applications/editors/vim/configurable.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index 8e799df7a8b2..710ceb7d31f1 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -5,6 +5,9 @@ args@{pkgs, source ? "default", ...}: with args;
 
 let inherit (args.composableDerivation) composableDerivation edf;
   nixosRuntimepath = pkgs.writeText "nixos-vimrc" ''
+    set nocompatible
+    syntax on
+
     function! NixosPluginPath()
       let seen = {}
       for p in reverse(split($NIX_PROFILES))
