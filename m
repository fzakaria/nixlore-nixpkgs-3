From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Tue, 05 Jan 2016 21:07:51 +0000
Message-ID: <11798.c169134290@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-169134290
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update: I tried taking out the PR lines that clear `PATH` in `gnatlink-wrapper.sh`, `ld-solaris-wrapper.sh` (probably not relevant), and `setup-hook.sh`. This let me get much further. However, I run into an error building the `gnum4` package (needed for building GHC). My suspicion is that I was unsetting a `PATH` that was being relied on by something like `patchShebangs`, and the bootstrapTools shell was leaking in as per the warning in the pure-darwin stdenv definition, but that's just a guess.

I dug into the m4 build failure a bit since it's a smaller thing to look at, and it's kind of interesting. The build failures are due to various checks in m4's build system to accommodate Apple's SDK. Since we still pull a version of LibSystem in, we run into trouble with things like redefinitions of `sigismember` and `sigaction` (from `signal.h` in `m4`'s `lib` directory). I tweaked the C pre-processor guards around a few things to nudge it further along, but then ran into a problem with clock resolution. I stopped digging at this point, but can keep going if anyone thinks it's helpful.

(ETA: If you're curious, one of the macros that changes when built in a nix-shell vs OS X shell is `@HAVE_POSIX_SIGNALBLOCKING@` which _is_ set in the `./configure`'ed package in the OS X shell, but not in the one `./configure`'ed in a nix-shell I ended up with through the PR modification described above.)

Alternatively, if I take the unpacked nixpkgs m4 package, and `./configure && make` in a regular OS X shell, it builds just fine with the normal OS X CLTools.

So either explicitly setting the `PATH` as suggested is still doing unwanted violence, or we previously had unintended dependencies on the PATH _not_ being pruned down so extensively.

To summarize the current situation, the only working version of this PR -- "working" in that the parts of nixpkgs I use all build, and compilers (clang and ghc) can be used outside of a nix shell -- is the one where only the call to `readlink` is changed to `@coreutils@/bin/readlink`. Every other variation of this fix has run aground somewhere.
