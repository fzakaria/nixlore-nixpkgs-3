From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Wed, 20 Dec 2017 09:07:10 +0000
Message-ID: <14164.c353006048@nixpkgs.nixlore.dev>
In-Reply-To: <14164@nixpkgs.nixlore.dev>
References: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164#issuecomment-353006048
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have not much clue about NixOS, so I did not built my own awesome package. Instead I literally did what I said above: I copied the binary built by NixOS to `/root/awesome` and used `patchelf` on that. Hence, I'm quite certain that the automatic patchelf run in fixup phase did not affect this at all.
Instead, it seems like `dlopen()` is sensitive to its caller: When called from the main binary, the RPATH (actually, RUNPATH) of the binary is used, while when called from a shared object, only that object's settings are used?! Google doesn't really find any documentation on this...

I just copied `libgmodule-2.0.so.0` to `/root/`, too, and used `patchelf` to append the directory containing `libcairo-gobject.so.2` to its RPATH (well, RUNPATH). Then I replaced the `LD_LIBRARY_PATH` from my previous comment with `LD_LIBRARY_PATH=.` (= make awesome use the patched `libgmodule-2.0.so.0`). With this I was able to run awesome without any "real" `$LD_LIBRARY_PATH`.

I don't know how to incorporate this into NixOS. I guess you do not want to make glib (which is where `libgmodule-2.0.so.0` comes from) depend on cairo, so...
You could patch awesome to `dlopen("libcairo-gobject.so.2")` at the beginning of `main()`. This is ugly, but could work.

The above raises a question for me: Does `libgmodule` work on NixOS? From the above analysis, it should pretty much always fail to find libraries, unless they appear in `$LD_LIBRARY_PATH`?!

Edit: I took a look at glibc's source code.
For RPATH it checks the RPATH of the loading object, then the loader of that one etc: https://sources.debian.org/src/glibc/2.25-2/elf/dl-load.c/?hl=2125#L2238-L2251
For RUNPATH it checks only the loading object, without "going recursive": https://sources.debian.org/src/glibc/2.25-2/elf/dl-load.c/?hl=2125#L2272-L2278
So only the RUNPATH for `libgmodule-2.0.so.0` is considered here. Awesome's RUNPATH is ignored. That's why loading fails.
