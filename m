From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: fix 'locale' path
Date: Tue, 19 Jun 2018 16:56:46 +0000
Message-ID: <41843.c398470564@nixpkgs.nixlore.dev>
In-Reply-To: <41843@nixpkgs.nixlore.dev>
References: <41843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41843#issuecomment-398470564
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this breaks building for platformio, as it overrides the package for an older version of click. It fails while applying the patch

```
copying path '/nix/store/0fbamfgfcharvqa1md6phn7z8plcqmq1-python2.7-cffi-1.11.5-dev' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/v76hnxqbw0wz6lz08mznnxc46s6rjk3i-click-5.1.tar.gz
source root is click-5.1
setting SOURCE_DATE_EPOCH to timestamp 1439810654 of file click-5.1/setup.cfg
patching sources
applying patch /nix/store/41fjj9kpfz3x96l66mlhabld6gvgqyl1-fix-paths.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/click/_unicodefun.py     2018-06-11 15:08:59.369358278 +0200
|+++ b/click/_unicodefun.py     2018-06-11 15:09:09.342325998 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
builder for '/nix/store/k92ind9vxl601yn1jnsg8w5wxpqyl58g-python2.7-click-5.1.drv' failed with exit code 1
````

Edit: See PR #42254 for a fix
