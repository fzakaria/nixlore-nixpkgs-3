From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Mon, 29 Jan 2018 03:22:33 +0000
Message-ID: <30429.c361130111@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-361130111
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress on the gpgme python packaging but it still fails in the postinstallation phase with 
```
glibPreFixupPhase
post-installation fixup
Moving /nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0/lib/cmake to /nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev/lib/cmake
rmdir: failed to remove '/nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0/lib': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0
shrinking /nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0/lib/libgpgme.so.11.19.0
shrinking /nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0/lib/libgpgmepp.so.6.5.0
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0/lib 
patching script interpreter paths in /nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0
checking for references to /tmp/nix-build-gpgme-1.10.0.drv-0 in /nix/store/jzm6iwps6lys6vfxwpn7pnw976gy6011-gpgme-1.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev
shrinking /nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev/bin/gpgme-tool
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev/lib  /nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev/bin 
patching script interpreter paths in /nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev
/nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gpgme-1.10.0.drv-0 in /nix/store/vv1d1469zvh4mc0hgdp3r0fmba52qs12-gpgme-1.10.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lhfzgh30949nhh9mdw3gnawagi4h7j5z-gpgme-1.10.0-info
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lhfzgh30949nhh9mdw3gnawagi4h7j5z-gpgme-1.10.0-info
checking for references to /tmp/nix-build-gpgme-1.10.0.drv-0 in /nix/store/lhfzgh30949nhh9mdw3gnawagi4h7j5z-gpgme-1.10.0-info...
Obtaining file:///home/teto
    Complete output from command python setup.py egg_info:
    running egg_info
    creating gpg.egg-info
    writing gpg.egg-info/PKG-INFO
    writing dependency_links to gpg.egg-info/dependency_links.txt
    writing top-level names to gpg.egg-info/top_level.txt
    writing manifest file 'gpg.egg-info/SOURCES.txt'
    error: package directory 'gpg' does not exist
    
    ----------------------------------------
Command "python setup.py egg_info" failed with error code 1 in /home/teto/
```
I dont know what invokes the egg_info, I grepped for it in nixpkgs to no avail. @FRidh any idea ? I use for my tests a local src if that helps ` src = /home/teto/gpgme;`.
