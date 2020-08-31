From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Mon, 31 Aug 2020 04:03:51 +0000
Message-ID: <36947.c683537235@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-683537235
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize, `glibc` still ships bootstrap libgcc_s:
```
$ patchelf --print-rpath $(nix-build --no-out-link '<nixpkgs>' -A glibc)/lib/libgcc_s.so.1
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.27/lib
```
but any final stage package should use libgcc_s from gccForLibs instead:
```
$ patchelf --print-rpath $(nix-build --no-out-link '<nixpkgs>' -A gccForLibs.lib)/lib/libgcc_s.so.1
/nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib
$ ldd $(nix-build --no-out-link '<nixpkgs>' -A lzip)/bin/lzip | grep gcc_s
libgcc_s.so.1 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libgcc_s.so.1 (0x00007ff8ede7c000)
```
