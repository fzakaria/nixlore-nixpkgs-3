From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Mon, 18 Dec 2017 07:28:16 +0000
Message-ID: <31263.c352345967@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-352345967
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've updated the patch to resolve the linking issue on 2.26. They have rewritten build system for rtld between 2.25 and 2.26, here's what it does now:

```
# Link together the dynamic linker into a single relocatable object.
# First we do a link against libc_pic.a just to get a link map,
# and discard the object produced by that link.  From the link map
# we can glean all the libc modules that need to go into the dynamic
# linker.  Then we do a recursive make that goes into all the subdirs
# those modules come from and builds special rtld-foo.os versions that
# are compiled with special flags, and puts these modules into rtld-libc.a
# for us.  Then we do the real link using rtld-libc.a instead of libc_pic.a.

# If the compiler can do SSP, build the mapfile with dummy __stack_chk_fail
# and __stack_chk_fail_local symbols defined, to prevent the real things
# being dragged into rtld even though rtld is never built with stack-
# protection.
```

The problem is that the final link map (`librtld.os.map`) doesn't have `strncmp` while `librtld.map` has it.

I've included `../string/strncmp.c` and added `-z muldefs` to link that produces the first link map (because at this point there would be two `strncmp` implementations present at the same time, but the next links would not have any `strncmp` other than one that was explicitly included above).

This is hacky and hopefully I'll find how to resolve the root cause of the issue.

Also I'll merge your changes.
