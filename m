From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Mon, 02 Nov 2020 20:20:53 +0000
Message-ID: <79303.c720702694@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-720702694
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NIX_CFLAGS_COMPILE` is consistent and reliable

@edolstra Well, my argument in the issue description is exactly the opposite: By sneaking flags past the build system, things actually stop working as expected.

I've lost many working days figuring out why some programs don't link, only to find out that one of my dependencies snuck an `-L` flag past the build system with `NIX_CFLAGS_COMPILE`. This happens especially when using C/C++ dependencies from other languages.

(Also, if we followed your argument all the way through, we might as well get rid of `buildInputs`, the `pkgconfig` hook and so on, and sneak _all_ the dependencies past the build systems whose job it is to manage them.)

> figuring out the magic incantation (often silently ignored) to tell the build system to pass a flag to the C compiler

Is that really a practical problem? Most build systems make it straightforward to do this today (and for the big ones like Autoconf, CMake, and Meson I've written in the description what the straightforward way is). It's similarly easy for non-C toolchains that may invoke C compilers on the way, like Haskell.

Also, this issue is not suggesting to outright forbid the use of `NIX_CFLAGS_COMPILE` (there may still be cases where it's unavoidable), but to do the grunt work of getting rid of hacks where there's a clean way to do it.
