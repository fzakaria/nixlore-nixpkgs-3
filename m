From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Wed, 31 Jul 2019 15:54:49 +0000
Message-ID: <64400.c516910442@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-516910442
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we're on CMake 3.14.5.

I don't think it says CMP0060 will cause it to _always_ happen, see here: https://cmake.org/cmake/help/latest/command/target_link_libraries.html#command:target_link_libraries
> There are some cases where CMake may ask the linker to search for the library (e.g. /usr/lib/libfoo.so becomes -lfoo), such as when a shared library is detected to have no SONAME field. _See policy CMP0060 for discussion of **another case**_.

I forced the build by manually passing linker flags, and I noticed that the resulting binary in our case has the expected reference:
```
 0x0000000000000001 (NEEDED)             Shared library: [luv.so]
```
(Although it doesn't acquire the `RUNPATH` for some reason.)

---

In any case, it looks like this is not a NixOS-specific issue - it will arise on any distribution that doesn't rename the lua shared object. I think you guys need to take this up with CMake and the Lua build system to figure out the right way forward.
