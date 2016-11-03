From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdgmenumaker: 0.9 -> 1.1
Date: Thu, 03 Nov 2016 08:37:45 +0000
Message-ID: <20065.c258087004@nixpkgs.nixlore.dev>
In-Reply-To: <20065@nixpkgs.nixlore.dev>
References: <20065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20065#issuecomment-258087004
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the issue is related to the sha256 sum on Darwin:

```
[...]
unpacking source archive /private/var/folders/my/m6ynh3bn6tq06h7xr3js0z7r0000gn/T/nix-build-xdgmenumaker-1.1-src.drv-0/1.1.tar.gz

output path ‘/nix/store/wzm623wycf5q8jg97ci46p0qvw114vi0-xdgmenumaker-1.1-src’ has r:sha256 hash ‘1fpy6v0lc2y30cds3772lwkms6c76gn0j93fgk6za05iyrasb7sz’ when ‘11mqafpgfnz0h0d6fxd1xsfsjxzg1abvwqgwy9jmm5xhcjx3c3l7’ was expected

cannot build derivation ‘/nix/store/ah42wnf12430r63xrqbsq9pjp9laybzd-xdgmenumaker-1.1.drv’: 1 dependencies couldn't be built

error: build of ‘/nix/store/ah42wnf12430r63xrqbsq9pjp9laybzd-xdgmenumaker-1.1.drv’ failed

The invocation of "nix-build -A xdgmenumaker /Users/travis/.nox/nixpkgs" failed
```

But on my system the calculated hash is right:

```
$ nix-prefetch-url -A xdgmenumaker.src
downloading ‘https://github.com/gapan/xdgmenumaker/archive/1.1.tar.gz’... [140/0 KiB, 41.9 KiB/s]
unpacking...
path is ‘/nix/store/wzm623wycf5q8jg97ci46p0qvw114vi0-xdgmenumaker-1.1-src’
11mqafpgfnz0h0d6fxd1xsfsjxzg1abvwqgwy9jmm5xhcjx3c3l7
```

I do not understand why the calculated hash on my system is not accepted by Darwin on travis. Seems to be a travis issue.
