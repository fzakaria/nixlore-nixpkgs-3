From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Sat, 22 Feb 2020 11:03:03 +0000
Message-ID: <80702.c589945080@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-589945080
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced a similar problem with `glxinfo`, `glxgears`, and `steam` installed by `nix-env`. Forcibly upgrading them by `nix-env -u ... --always`  fixed the issue.

It seems that the problem was caused by the application and its dependencies linking to an older version of glibc than what `/run/opengl-driver/lib/libGLX_mesa.so.0` links to, though I'm not entirely sure how all of this works.

```
$ objdump -x glxgears-fail | grep glibc
  RUNPATH              [...]:/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib
$ objdump -x glxgears-ok | grep glibc
  RUNPATH              [...]:/nix/store/8g1v3sf0xvf044sz1b4kcrg1i86z9bh7-glibc-2.30/lib
objdump -x /run/opengl-driver/lib/libGLX_mesa.so.0 | grep glibc
  RUNPATH              [...]:/nix/store/1ncwrl8bplq3xhmj8pxfkx4y0i90vmnx-glibc-2.30/lib:[...]
```

When `LD_DEBUG=files` is given, `glxgears-fail` produces the following output:

```
$ env LD_DEBUG=files ./glxgears-fail
[...]
      3828:	file=libGLX_mesa.so.0 [0];  dynamically loaded by /nix/store/ym4x1sv39xgsc4hvhdnmavbwy4yg2wsc-libglvnd-1.2.0/lib/libGLX.so.0 [0]
      3828:	file=libGLX_mesa.so.0 [0];  generating link map
      3828:	  dynamic: 0x00007f7339a124c0  base: 0x00007f7339998000   size: 0x00000000000846e8
      3828:	    entry: 0x00007f73399b4ee0  phdr: 0x00007f7339a15000  phnum:                 10
[...]
      3828:	/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6: error: version lookup error: version `GLIBC_2.29' not found (required by /run/opengl-driver/lib/libGLX_mesa.so.0) (fatal)
      3828:
      3828:	file=/run/opengl-driver/lib/libGLX_mesa.so.0 [0];  destroying link map
```
