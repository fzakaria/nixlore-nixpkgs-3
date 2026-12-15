From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pinentry_mac: silence pointer warnings to fix build with Clang 23
Date: Tue, 15 Dec 2026 12:04:31 +0000
Message-ID: <602743.patch.1b931dc42580@nixpkgs.nixlore.dev>
In-Reply-To: <602743@nixpkgs.nixlore.dev>
References: <602743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602743/commits/1b931dc425806618760ad22589f22ec20d764104
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94557c59ad380119f7422e5146a9917971b04028)
---
 pkgs/tools/security/pinentry/mac.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 9e862930f596..61507934133a 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -54,6 +54,9 @@ stdenv.mkDerivation rec {
     "--with-libassuan-prefix=${libassuan.dev}"
   ];
 
+  # Silence incompatible pointer types errors building KeychainSupport.m.
+  env.OBJCFLAGS = "-Wno-error=incompatible-pointer-types";
+
   installPhase = ''
     mkdir -p $out/Applications $out/bin
     mv macosx/pinentry-mac.app $out/Applications
