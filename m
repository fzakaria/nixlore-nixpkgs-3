From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sun, 12 May 2019 19:34:10 +0000
Message-ID: <24844.c491622652@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491622652
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already have this problem all the time because we don't put everything in `/usr` :)

But this problem has been addressed since the beginning of NixOS, and we got used to dealing with it. Fundamentally changing how libraries are linked could cause breakages over the entire nixpkgs and increase maintenance effort. We would also lose the machine library directory capability with absolute linking in general.

> One other option that might be worth considering is using the existing `ld.so.cache` mechanism, but generating per-package caches instead of a global shared cache.

Looks possible, but:
- We would need to change glibc to allow some ELF attribute to specify the cache file that applies to that binary and implement loading and consulting it. The current cache implementation in glibc uses global variables so refactoring would be needed.
- These cache files would increase disk usage and be annoying to look at. Loading the cache files itself has a performance impact (for every library/executable the cache file will also need to be loaded).
- `ldconfig` would need to be patched to work for this case. I can't even figure out how to generate a cache file for a trivial case with a directory containing a single library. Looks like it is trying to chroot and failing (since it's not root). And restricting to a certain set of libraries would need to be implemented.

We should also strive to make the simplest solution and not deviate too much from how things are done now. Making fundamental changes causes breakage and increases maintenance effort if we deviate from conventions.

As far as my proposal is concerned, from looking at the code, I now think that instead of adding search directories to `DT_NEEDED`, **we should add library names to `DT_RUNPATH` entries**. For example like this: `DT_RUNPATH=/foo/lib[libfoo.so.1,libfoo-extra.so.1]:/bar/lib[libbar.so.2]`. So the first path would only be considered when `libfoo.so.1` or `libfoo-extra.so.1` is being loaded. I think that would be simpler to implement and closer to existing conventions.

What would be needed:
- Implement this `DT_RUNPATH` extension in glibc. The changes needed are localized to search-path code (`r_search_path_struct`, `decompose_rpath`, `open_path`), mostly just adding new code and no major refactoring. Note that this syntax would also work for `RPATH` and `LD_LIBRARY_PATH` because the same code is used.
- Modify `patchelf` so that `--shrink-rpath` adds these `[sonames]` to each directory in `DT_RUNPATH`. It already knows what they are because it checks `DT_NEEDED` to see if the directory should be stripped, so this should be simple.
- Testing and seeing that it works (why wouldn't it?). I don't see how it could cause any significant breakage. Maybe if some package definition does something funny with `DT_RUNPATH`, but appending/prepending to `DT_RUNPATH` (`--print-rpath`+`--set-rpath`) will be fine.
