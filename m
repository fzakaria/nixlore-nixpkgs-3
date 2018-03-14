From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 18:01:37 +0000
Message-ID: <31263.c373118930@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373118930
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `/usr/lib` and `/lib` we can just use `nix-ld-so.cache` which would give performance improvements too and is much closer to what usual FHS-compliant OSes do.

That would be (extensionally) equivalent to `/usr/lib` in `NIX_LD_LATE_RPATH` (after the stuff I cite below, I guess, I have now call it `NIX_LD_LATE_RUNPATH` instead). I agree that for FHS environments and `/run/current-system/sw` it would be nice to have an `ld.so.cache` for performance reasons, but it's an orthogonal thing.

To cite `man 8 ld.so` (with some stuff not relevant to this discussion/NixOS removed):

> If a shared object dependency does not contain a slash, then it is searched for in the following order:
> o  Using the directories specified in the DT_RPATH dynamic section attribute of the binary if present and DT_RUNPATH attribute does not exist.
> o  Using the environment variable LD_LIBRARY_PATH (unless the executable is being run in secure-execution mode; see below)
> o  Using the directories specified in the DT_RUNPATH dynamic section attribute of the binary if present. Such directories are searched only to find those objects  required by DT_NEEDED (direct dependencies) entries and do not apply to those objects' children, which must themselves have their own DT_RUNPATH entries.
> o  From the cache file /etc/ld.so.cache.
> o  In  the default path /lib, and then /usr/lib.

So, the order is: `RPATH` (which you are not supposed to use), `LD_LIBRARY_PATH`, `RUNPATH`, `ld.so.cache`, default paths. We patch our ld to ignore the default `ld.so.cache` and the default paths. I, basically, propose we simply make that last part configurable in unsafe mode. (We can make `ld.so.cache` configurable too, but that's orthogonal.) This, as far as I can see, immediately solves Steam issues. But it doesn't solve vnd issues.

To repeat, you _can't_ solve vnd issues with `ld.so.cache` and `NIX_LD_LATE_RUNPATH` for nix-built binaries because they have _lower_ priority than `DT_RUNPATH`. For instance, your app built with nix will always refer to Mesa from its `DT_RUNPATH` instead of `libGL` you shoved into `ld.so.cache`.

Hence these are two different issues.

But if your app was not linked against nixpkgs' Mesa explicitly (or if it was removed from its `RUNPATH` explicitly), then, yes, `ld.so.cache` and `NIX_LD_LATE_RUNPATH` would work. Which is why this should work for Steam games too.
