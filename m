From: "Victor Berger" <victor.berger@m4x.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drbd: Fix incorrect substitution in derivation
Date: Mon, 05 Jun 2017 14:25:10 +0000
Message-ID: <26403.patch.72b9aad4a2eb@nixpkgs.nixlore.dev>
In-Reply-To: <26403@nixpkgs.nixlore.dev>
References: <26403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26403/commits/72b9aad4a2eb16efc927fb6b216906a308455312
X-GitHub-Login: elinorbgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this, the build failed as the generated udev rules file
refers to a non-existing file, due to an incorrect substitution.
---
 pkgs/os-specific/linux/drbd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/drbd/default.nix b/pkgs/os-specific/linux/drbd/default.nix
index ead0d41ab8d9..5c0fae7bf4fa 100644
--- a/pkgs/os-specific/linux/drbd/default.nix
+++ b/pkgs/os-specific/linux/drbd/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
       substituteInPlace user/legacy/Makefile.in \
         --replace '$(DESTDIR)/lib/drbd' '$(DESTDIR)$(LIBDIR)'
       substituteInPlace user/drbdadm_usage_cnt.c --replace /lib/drbd $out/lib/drbd
-      substituteInPlace scripts/drbd.rules --replace /sbin/drbdadm $out/sbin/drbdadm
+      substituteInPlace scripts/drbd.rules --replace /usr/sbin/drbdadm $out/sbin/drbdadm
     '';
 
   makeFlags = "SHELL=${stdenv.shell}";
