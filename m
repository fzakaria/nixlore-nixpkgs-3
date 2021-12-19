From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 22:16:12 +0000
Message-ID: <21751.c997471353@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997471353
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I have any good explanation here, but I would be happy to run any tests you think would be useful. Three things seem to be happening:

* My stdenv does not contain wrappers whose names are prefixed. This is also the case on the aarch64 build that failed.
* The directory containing the unwrapped binaries ends up in PATH in the nix build (after the wrapper directory, but still).
* The newer version of the `AX_PROG_CC_FOR_BUILD` macro guesses a prefixed binary name (`aarch64-unknown-linux-gnu-gcc`) and the only thing on the PATH matching that name is the unwrapped version.

The end result is that the macro ends up finding an unwrapped compiler. The macro was only updated last year (in https://github.com/autoconf-archive/autoconf-archive/pull/207), and the first version of `autoconf-archive` that contains the updated version was released this year, so not a lot of packages have updated yet, and the number of packages that use `CC_FOR_BUILD` is probably not too large.
