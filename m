From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Wed, 20 Dec 2017 16:20:55 +0000
Message-ID: <14164.c353109288@nixpkgs.nixlore.dev>
In-Reply-To: <14164@nixpkgs.nixlore.dev>
References: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164#issuecomment-353109288
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Here's the line in `dlopen` that gets the instruction pointer in the caller:
https://sources.debian.org/src/glibc/2.23-1/dlfcn/dlopen.c/#L84
And here is the line of code that seems to translate that into a loaded library:
https://sources.debian.org/src/glibc/2.24-12/elf/dl-open.c/?hl=598#L222
The resulting handle is then passed to `_dl_map_object`:
https://sources.debian.org/src/glibc/2.24-12/elf/dl-open.c/?hl=598#L237
...which accesses things like `->l_info[DT_RUNPATH]`:
https://sources.debian.org/src/glibc/2.24-12/elf/dl-load.c/?hl=867#L2271

So yes, I have not actually tried this in a self-contained example, but to me it looks like `dlopen` only checks the `DT_RUNPATH` of the object that called it. So, for loading `libcairo-gobject.so.2`, the RUNPATH in the `awesome` binary is ignored, because `dlopen` is called from `libgmodule`.
This also fits with my other experiment above: When adding the path to `libcairo-gobject.so.2` to the binaries's `DT_RUNPATH`, the library is still not found. When adding the path to `libgmodule-2.0.so.0`'s `DT_RUNPATH`, everything starts working.

Edit: I haven't figured out all the bits and pieces, but this looks at least related: https://sources.debian.org/src/glibc/2.24-12/include/libc-symbols.h/?hl=157#L157


Edit: Note that the following can also be replaced with `--search`: https://github.com/NixOS/nixpkgs/blob/98a9d815e05dd56aba0f9040d96092335cd90444/nixos/modules/services/x11/window-managers/awesome.nix#L49-L50
