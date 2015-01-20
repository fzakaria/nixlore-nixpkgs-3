From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Hardening ssh
Date: Tue, 20 Jan 2015 14:52:14 +0000
Message-ID: <5870.patch.d2fa06c37a4f@nixpkgs.nixlore.dev>
In-Reply-To: <5870@nixpkgs.nixlore.dev>
References: <5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5870/commits/d2fa06c37a4f1945ae7408c2d6a78fc658d32685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep only higher than 2048 bits length prime numbers used for the Diffie-Hellman Group Exchange key exchange method
---
 pkgs/tools/networking/openssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 19957de5d1c8..164d73c8fdc2 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
       cp contrib/ssh-copy-id.1 $out/share/man/man1/
 
       mkdir -p $out/etc/ssh
-      cp moduli $out/etc/ssh/
+      [ $(awk '$5 > 2000' moduli |wc -l) -gt 10 ] && ( awk '$5 > 2000' moduli > $out/etc/ssh/moduli ) || cp moduli $out/etc/ssh/
     '';
 
   installTargets = "install-nosysconf";
