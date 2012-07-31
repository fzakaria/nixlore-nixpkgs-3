From: "Laszlo Nagy" <rizsotto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix w3m configure problem on non-chroot build env.
Date: Tue, 31 Jul 2012 21:51:44 +0000
Message-ID: <77.patch.ed8c4b0585da@nixpkgs.nixlore.dev>
In-Reply-To: <77@nixpkgs.nixlore.dev>
References: <77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77/commits/ed8c4b0585daba9c8f39f06c33edeed7d80d1505
X-GitHub-Login: rizsotto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script picks up libbsd.so from the host machine.
It uses simple find command to locate the file, but the linker
can not use it.

The fix replace the search path to /no-such-path
---
 pkgs/applications/networking/browsers/w3m/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index d5294c961e64..2a05e920d5f1 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   configureFlags = "--with-ssl=${openssl} --with-gc=${boehmgc}";
 
   preConfigure = ''
+    substituteInPlace ./configure --replace "/lib /usr/lib /usr/local/lib /usr/ucblib /usr/ccslib /usr/ccs/lib /lib64 /usr/lib64" /no-such-path
     substituteInPlace ./configure --replace /usr /no-such-path
   '';
 
