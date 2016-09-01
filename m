From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-gnutella: disable bindnow/fortify/pic/relro hardening
Date: Thu, 01 Sep 2016 16:18:18 +0000
Message-ID: <18195.patch.f46d95c7b27f@nixpkgs.nixlore.dev>
In-Reply-To: <18195@nixpkgs.nixlore.dev>
References: <18195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18195/commits/f46d95c7b27f94e43869bc9c84507308c6862329
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on debian's settings at https://lintian.debian.org/full/lucab@debian.org.html#gtk-gnutella_1.1.8-2
---
 pkgs/tools/networking/p2p/gtk-gnutella/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/p2p/gtk-gnutella/default.nix b/pkgs/tools/networking/p2p/gtk-gnutella/default.nix
index 3b5b83c05e1b..a29503aba1e7 100644
--- a/pkgs/tools/networking/p2p/gtk-gnutella/default.nix
+++ b/pkgs/tools/networking/p2p/gtk-gnutella/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ bison binutils gettext pkgconfig ];
   buildInputs = [ glib gnutls gtk libxml2 zlib ];
 
+  hardeningDisable = [ "bindnow" "fortify" "pic" "relro" ];
+
   configureScript = "./build.sh --configure-only";
 
   meta = with stdenv.lib; {
