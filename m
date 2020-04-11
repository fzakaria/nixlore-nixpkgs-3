From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libgccjit (for trying gccemacs)
Date: Sat, 11 Apr 2020 23:52:05 +0000
Message-ID: <75288.c612537821@nixpkgs.nixlore.dev>
In-Reply-To: <75288@nixpkgs.nixlore.dev>
References: <75288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75288#issuecomment-612537821
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: I forked the entire gcc9 directory into my nixpkgs-user-repository, got
libgccjit to compile, then worked on deleting a lot of the unnecessary
components. There's still quite a bit more related to cross-compilation that I
could prune, but at any rate the built artifact is not working, due to ld being
unable to find crti.o, which is in glibc. It looks like there's an issue as well
with the load path on gcc, which puts artifacts into:

```
${prefix}/gcc/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/
```

Even adding this onto the RPath, I still get issues.

Here's the code:
https://github.com/bhipple/nur-packages/blob/master/default.nix#L27

gccjit can be compiled from my NUR repository by adding the overlay:
https://github.com/nix-community/NUR

And then running:
```
nix-build -A nur.repos.bhipple.gccjit
```
This will pass the build, but fail at runtime, since the jitter doesn't work due to missing libs as mentioned.

Here's a minimal test case to reproduce:

```
#!/usr/bin/env nix-shell
#! nix-shell -I nixpkgs=/home/bhipple/src/nixpkgs -p gccjit -i bash
gcc hello.c \
    -o hello \
    -lgccjit

./hello
```

where hello.c is the first file from the tutorial here:
https://gcc.gnu.org/onlinedocs/jit/intro/tutorial01.html

You'll see it immediately crash due to missing crti.o, even though I've made
some effort to put those dirs into the binary RPaths.

Not sure when I'll get more time to hack on it, so I figured I'd post some
progress in case anyone else has ideas or sees something obvious. I'm quite keen
to try out gccemacs though as the performance looks amazing, so maybe I'll hack
on it again soon. 

The actual emacs part will be trivial once we get the jitter going, and I'll
build a cachix cache so others don't have to recompile it.
