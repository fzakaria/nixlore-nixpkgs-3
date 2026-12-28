From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/63] perlPackages.libnet: 3.16 -> 3.19
Date: Mon, 28 Dec 2026 03:12:33 +0000
Message-ID: <608321.patch.fd8f965e65e3@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/fd8f965e65e3027f1e44e3e2f35d17ebb659d75a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ec2a42218e7f..f5d931af007f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19089,11 +19089,15 @@ with self;
 
   libnet = buildPerlPackage {
     pname = "libnet";
-    version = "3.16";
+    version = "3.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-3.16.tar.gz";
-      hash = "sha256-QUcrAEfLoCwgPT0CudTPcrQTRpl7JsebRZvmFZsMCHU=";
+      url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-3.19.tar.gz";
+      hash = "sha256-vhbqnlOygNzcxTkmDt8Dtj2vYpftKVzuYmXIBacUnOI=";
     };
+    # AI_ADDRCONFIG ignores the sandbox's loopback-only interfaces.
+    preCheck = ''
+      sed -i '/^use strict;/a use Socket (); BEGIN { undef &Socket::AI_ADDRCONFIG }' t/ftp_active_peer.t
+    '';
     meta = {
       description = "Collection of network protocol modules";
       license = with lib.licenses; [
