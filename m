From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation of clang (or llvmPackages*.tools) fails to evaluate
Date: Wed, 31 Oct 2018 01:27:33 +0000
Message-ID: <49475.c434528831@nixpkgs.nixlore.dev>
In-Reply-To: <49475@nixpkgs.nixlore.dev>
References: <49475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49475#issuecomment-434528831
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 30 Oct 2018 15:00:23 -0700, John Ericson <notifications@github.com> wrote:
> This is because `targetPackages.targetPackages` = `targetPackages` in cross builds. This because at then end of `/pkgs/stdenv/booter.nix` it makes a fake stadenv so things like `targetPackages.stdenv.cc` go to a good choice of C compiler to use at run time (a choice that would technically be made by the next change).
>
> In this case, well, there is no next stage so hard to tell what runtime libraries to use! It's unfortunate. Not sure what the best fix is.

Shouldn't this default to `hostPackages` or so -- we seem able to populate
`targetPackages` under normal circumstances, this seems similar?

That said, once I realized/discovered this only errors with
`clang` and `llvmPackages.tools` this is less of a problem in practice.
I think.

> ```
> nix build -f channel:nixos-unstable pkgsCross.musl64.llvmPackages.clang-unwrapped
> ```
> builds fine since it has no runtime libs.
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/49475#issuecomment-434485792Non-text part: text/html
