From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim install fails with missing libluv.so.1
Date: Sun, 22 Mar 2020 05:23:51 +0000
Message-ID: <81206.c602150139@nixpkgs.nixlore.dev>
In-Reply-To: <81206@nixpkgs.nixlore.dev>
References: <81206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81206#issuecomment-602150139
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the root problem here is that luarocks has a poor implementation of "move". Combined with the build's behavior being affected by filesystem ordering the result is essentially random.

The [implementation of move][] calls out to the operating system commands [`cp`][] and [`rm`][]. Building with `NIX_DEBUG = 2` will contain a sequence of `cp`, `chmod` and `rm`. I've extracted the [relevant part of the log][]. The **critical aspect** here is that by default, unix `cp` will dereference symlinks and copy their contents.

[implementation of move]: https://github.com/luarocks/luarocks/blob/568624c42d3ce2e0781e644e881f4b696424829f/src/luarocks/fs/lua.lua#L1099-L1103

[`cp`]: https://github.com/luarocks/luarocks/blob/568624c42d3ce2e0781e644e881f4b696424829f/src/luarocks/fs/unix/tools.lua#L60
[`rm`]: https://github.com/luarocks/luarocks/blob/568624c42d3ce2e0781e644e881f4b696424829f/src/luarocks/fs/unix/tools.lua#L97

[relevant part of the log]: https://gist.github.com/thefloweringash/f648bd064d1b8d59e673d3e6a99a16df

My theory: luarocks scans the directory for external libraries in filesystem order
and attempts to move all shared libraries from `/luv-1.34.1-1-rocks/luv/1.34.1-1/lib/` to `/lib/lua/5.1/`. At which point one of 3! things will happen, but the two main ones are:

#### Failure case
1. `libluv.1.34.1.dylib` is copied and deleted
2. `libluv.dylib` and `libluv.1.dylib`, now broken symlinks, fail to copy

#### Success Case

1. `libluv.dylib` and `libluv.1.dylib` are copied by dereferencing, and deleted
2. `libluv.1.34.1.dylib` is copied and deleted

Either way is wrong to some degree, but one of them happens to work well enough for downstream packages to build.

If I build locally, the filesystem order I get seems to work, so we can inspect the two results:

#### Failure case

```
$ tree -sh ./result/lib/lua/5.1 ./result/luv-1.34.1-1-rocks/luv/1.34.1-1/lib
./result/lib/lua/5.1
├── [136K]  libluv.1.34.1.dylib
└── [  96]  pkgconfig
    └── [ 436]  libluv.pc
./result/luv-1.34.1-1-rocks/luv/1.34.1-1/lib
├── [  19]  libluv.1.dylib -> libluv.1.34.1.dylib
└── [  14]  libluv.dylib -> libluv.1.dylib
```

#### Success case
```
$ tree -sh ./result/lib/lua/5.1 ./result/luv-1.34.1-1-rocks/luv/1.34.1-1/lib
./result/lib/lua/5.1
├── [136K]  libluv.1.34.1.dylib
├── [136K]  libluv.1.dylib
├── [136K]  libluv.dylib
└── [  96]  pkgconfig
    └── [ 436]  libluv.pc
./result/luv-1.34.1-1-rocks/luv/1.34.1-1/lib [error opening dir]
```

I've been focusing on this for darwin since the failure case happens to be cached, but I believe it applies equally to linux.
