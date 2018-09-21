From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] netbsd.terminfo: break libcurses dep cycle with simple decl of use_env
Date: Fri, 21 Sep 2018 04:23:33 +0000
Message-ID: <47098.patch.d08ff06d0a20@nixpkgs.nixlore.dev>
In-Reply-To: <47098@nixpkgs.nixlore.dev>
References: <47098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47098/commits/d08ff06d0a207a64c8a7f34c275239bc6d495ffa
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 50f4416ade89..3ef458c1ca9d 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -542,6 +542,8 @@ in rec {
     makeFlags = [ "INCSDIR=/include" ];
     postPatch = ''
       substituteInPlace term.c --replace /usr/share $out/share
+      substituteInPlace setupterm.c --replace '#include <curses.h>' 'void use_env(bool);'
+
     '';
     postInstall = ''
       (cd $NETBSDSRCDIR/share/terminfo && make && make BINDIR=/share install)
