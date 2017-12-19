From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Tue, 19 Dec 2017 11:13:04 +0000
Message-ID: <14164.c352718096@nixpkgs.nixlore.dev>
In-Reply-To: <14164@nixpkgs.nixlore.dev>
References: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164#issuecomment-352718096
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i tried to use RPATH instead of LD_LIBRARY_PATH but then awesome does not boot up anymore. Any other idea how to solve this?

Well, why not? Which library is not found? Why doesn't `dlopen` look in `RPATH` as it should?

For the list of environment variables given in the first comment (assuming the goal is to get rid of as many of them as possible):
```
export LUA_CPATH="/nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/lib/lua/5.2/?.so"${LUA_CPATH:+;}$LUA_CPATH
export LUA_PATH="/nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/share/lua/5.2/?.lua;/nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/share/lua/5.2/lgi/?.lua"${LUA_PATH:+;}$LUA_PATH
```
The above can be replaced with passing `--search /nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/lib/lua/5.2/ --search /nix/store/pc0lrj04hp54syzqgfiba8gk7lm7byk2-lgi-0.7.2/share/lua/5.2/lgi/` to awesome (needs at least v4.1, I think).
```
export GI_TYPELIB_PATH=/nix/store/n131myci13cns1q7x9a74awxqfpgqw3p-pango-1.38.1/lib/girepository-1.0:/nix/store/rbqrkq5g4yd6s6s67plqlg8yi65cy63i-gdk-pixbuf-2.32.3/lib/girepository-1.0:/nix/store/n2m8mk36686iilfq96r0hqpcjyhfdi78-gobject-introspection-1.46.0/lib/girepository-1.0:/nix/store/n131myci13cns1q7x9a74awxqfpgqw3p-pango-1.38.1/lib/girepository-1.0${GI_TYPELIB_PATH:+:}$GI_TYPELIB_PATH
```
Sorry, I don't know much about gobject-introspection myself, but I guess this env var cannot be easily avoided.

For LD_LIBRARY_PATH:
- cairo is loaded through `dlopen()` (through gobject-introspection) and `man dlopen` says that it should respect `DT_RPATH` tags.
- Same for pango
- Awesome itself does not use gobject-introspection. Assuming that lgi is properly built (=finds gobject-introspection on its own), I don't see why this entry is necessary at all.

That leaves `$PATH` for which I also don't think it is necessary, but I guess this was done for convenience so that "this random set of tools" is found via `$PATH` from the user's config.
