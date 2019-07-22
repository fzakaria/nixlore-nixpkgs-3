From: "Aria Edmonds" <aria@ar1as.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripgrep: turn withPCRE2 on by default
Date: Mon, 22 Jul 2019 09:22:31 +0000
Message-ID: <65254.patch.94e62564cb9c@nixpkgs.nixlore.dev>
In-Reply-To: <65254@nixpkgs.nixlore.dev>
References: <65254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65254/commits/94e62564cb9c04e726e1d40c16d7cab211696952
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is set by default in archpkgs and debian repos, and would confuse
fewer new users.
---
 pkgs/tools/text/ripgrep/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 1563fe744ef0..311767a786fc 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, rustPlatform, asciidoc, docbook_xsl, libxslt
 , Security
-, withPCRE2 ? false, pcre2 ? null
+, withPCRE2 ? true, pcre2 ? null
 }:
 
 rustPlatform.buildRustPackage rec {
