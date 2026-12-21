From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] passExtensions.pass-update: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:22:04 +0000
Message-ID: <605532.patch.a3f3405bc749@nixpkgs.nixlore.dev>
In-Reply-To: <605532@nixpkgs.nixlore.dev>
References: <605532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605532/commits/a3f3405bc749c02614952918a3b080047c87529c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/pass/extensions/update.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pa/pass/extensions/update.nix b/pkgs/by-name/pa/pass/extensions/update.nix
index af8725c70f10..256908d4fbd9 100644
--- a/pkgs/by-name/pa/pass/extensions/update.nix
+++ b/pkgs/by-name/pa/pass/extensions/update.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,6 +16,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-NFdPnGMs8myiHufeHAQUNDUuvDzYeoWYZllI9+4HL+s=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of lib/password-store/extensions/update.bash
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace "BASHCOMPDIR ?= /etc/bash_completion.d" "BASHCOMPDIR ?= $out/share/bash-completion/completions"
