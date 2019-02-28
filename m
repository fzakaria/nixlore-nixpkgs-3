From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 28 Feb 2019 02:17:32 +0000
Message-ID: <55750.c468109436@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-468109436
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command provided doesn't seem to work,
and switching `config` to `localSystem` evaluates
but perhaps unsurprisingly we don't have the means to bootstrap an LLVM
stdenv just yet.

Using `crossSystem` seems to work, at least looking at the proposed
list of derivations it prints.  Haven't finished building yet, so not
sure, but here's what might work:
```
$ nix-build -A hello --arg crossSystem '{ config = "x86_64-unknown-linux-musl"; useLLVM = true; }'
```
~Will

On Wed, 27 Feb 2019 17:09:18 -0800, Will Fancher <notifications@github.com> wrote:
> @matthewbauer Sweet! And the musl will be buillt with Clang?
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-468095081Non-text part: text/html
