From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Wed, 13 Mar 2019 18:14:23 +0000
Message-ID: <57120.c472543657@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-472543657
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-env -i clang`

Consider using `-iA`. The plain `-i` evaluates all derivations to lookup by derivation name this will be slower. The `-i`-like functionality is not provided by the new `nix` command line interface for that and other reasons.

The second reason why you shouldn't use `-i` to install a compiler has to do with how we do compilation in nixpkgs. The package with the name "clang" is a mostly vanilla compiler (we call it unwrapped), it is accessible via `clang.cc` attribute. When you use stdenv to do an actual build we don't want to use a standard compiler, we use wrappers that modify command line options to enforce some of the sandboxing as well as adding additional common flags (e.g. flags to use the right toolchain). That wrapper is accessible via `clang` attribute and it has name "clang-wrapper". If you want a "pure" compiler you should be looking to install the wrapper, which works nicely outside the nixpkgs build and picks up the correct linker.

Perhaps it would make sense to rename "clang" to "clang-unwrapped" and keep "clang-wrapped" as "clang-wrapped".
