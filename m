From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] github-copilot-cli: don't set SSL_CERT_DIR
Date: Wed, 16 Dec 2026 12:00:16 +0000
Message-ID: <603166.patch.d53658efe9f8@nixpkgs.nixlore.dev>
In-Reply-To: <603166@nixpkgs.nixlore.dev>
References: <603166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603166/commits/d53658efe9f88b447cde95074752beb4f2399178
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A wrapper setting a default value for SSL_CERT_DIR was added in
8c8786ce101c (github-copilot-cli: use universal node package,
2026-04-20) / # 511768.  That's no longer necessary, and indeed seems to
cause problems for me in at least some circumstances, e.g. when running
`curl -o /dev/null https://github.com` in a Bash shell launched from
within a Copilot session.

Removing this also means commands will generally use the certificate
store in the system's /etc directory.  That might not be the one in the
cacert package, e.g. if a NixOS user has configured
`security.pki.caCertificateBlacklist`.  If a user wants to change
behaviour from using the system certificate store, that should be
something they do deliberately rather than something the package does
for them.
---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 28d41e4a712a..270ec737b4a3 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   autoPatchelfHook,
-  cacert,
   fetchurl,
   glib,
   libsecret,
@@ -84,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flag "$out"/lib/github-copilot-cli/index.js \
       --add-flag --no-auto-update \
       --set-default NODE_NO_WARNINGS 1 \
-      --set-default SSL_CERT_DIR ${cacert}/etc/ssl/certs \
       --prefix PATH : "${lib.makeBinPath [ bash ]}"
   '';
 
