From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Tue, 19 Dec 2017 15:10:47 +0000
Message-ID: <14164.c352786625@nixpkgs.nixlore.dev>
In-Reply-To: <14164@nixpkgs.nixlore.dev>
References: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164#issuecomment-352786625
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I took a closer look and installed NixOS in qemu. As a first try, without modifying anything, the following command worked to start awesome (yes, I'm running this as root; line breaks added for readability):
```
env -i \
GI_TYPELIB_PATH=$GI_TYPELIB_PATH \
LD_LIBRARY_PATH=/nix/store/5mx1*cairo-1.14.10/lib \
HOME=/root \
DISPLAY=:1 \
/nix/store/2gi6wif*awesome-4.2/bin/.awesome-wrapped \
--search /nix/store/72v*lgi-0.9.1/lib/lua/5.2/ \
--search /nix/store/72v*lgi-0.9.1/share/lua/5.2/
```
So getting rid of `LUA_PATH` and `LUA_CPATH` seems to work.
(And yes, most stuff is already in RPATH, apparently.)

I then used `patchelf` to add that `LD_LIBRARY_PATH` to awesome's rpath and... that did not work...
According to `strace`, only `/nix/store/*glib-2.52.3/lib/libcairo-gobject.so.2`, `/nix/store/*pcre-8.41/lib/libcairo-gobject.so.2`, and `/nix/store/g1g31ah*-glibc-2.25-49/lib/libcairo-gobject.so.2` are checked, no other paths are searched?! Who pulled in pcre and why is the RPATH ignored?!? This is a completely different search path that is being applied.
Looking at `gobject-introspection` and `glib`, the code here does some weird dances, but in the end just calls `dlopen("libcairo-gobject.so.2")` which then fails, for whatever reason.

Out of a hunch, I checked `DT_RPATH` for `/nix/store/1nv*gobject-introspection-1.52.1/lib/libgirepository-1.0.so` and this at least contains a subset of the search path that is being used. No idea how `DT_RPATH` on binary and on shared library are combined, but apparently one overwrites the other?
@vcunat Thoughts?

Edit: Adding `LD_DEBUG=libs` produces a message that claims that the search path is the RUNPATH from `./awesome`, which it clearly is not?!
