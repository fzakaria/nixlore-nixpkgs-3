From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 18:50:52 +0000
Message-ID: <2856.c45418091@nixpkgs.nixlore.dev>
In-Reply-To: <2856@nixpkgs.nixlore.dev>
References: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856#issuecomment-45418091
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ditto for the other dylibs:

```
$ otool -D $(find $(nix-build '.' -A tcl) -name "*.dylib" | head -n1)
/nix/store/ic9a1bakfp9cpyg9xx3afnxpi5kiqckd-tcl-8.5.15/lib/libtcl8.5.dylib:
/nix/store/ic9a1bakfp9cpyg9xx3afnxpi5kiqckd-tcl-8.5.15/lib/libtcl8.5.dylib

$ otool -D $(find $(nix-build '.' -A luajit) -name "*.dylib" | head -n1)
/nix/store/g0qri9r9qbxj68ijzmyfm1vqszl869lw-luajit-2.0.3/lib/libluajit-5.1.2.0.3.dylib:
/nix/store/g0qri9r9qbxj68ijzmyfm1vqszl869lw-luajit-2.0.3/lib/libluajit-5.1.2.dylib

$ otool -D $(find $(nix-build '.' -A perl) -name "*.dylib" | head -n1)
/nix/store/7bn2m7i6j8fmkvg4wwhjzp22ix822gkp-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/libperl.dylib:
/nix/store/7bn2m7i6j8fmkvg4wwhjzp22ix822gkp-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/libperl.dylib
```
