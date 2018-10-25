From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces invalid executables when Musl is used as a libc
Date: Thu, 25 Oct 2018 18:02:28 +0000
Message-ID: <49071.c433149099@nixpkgs.nixlore.dev>
In-Reply-To: <49071@nixpkgs.nixlore.dev>
References: <49071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433149099
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using overrideAttrs instead? Otherwise it didn't work for me
either.

Thisis probably due to the same sorts of things that make overrideAttrs
generally what you should use:
https://nixos.org/nixpkgs/manual/#sec-pkg-overrideAttrs (and warning at top
of following blurb about overrideDerivation).

Unfortunately I personally remember this is true for one of them, but never
which one is which.  Luckily muscle memory usually gets it right as long as
I don't think about it too much haha.

On Thu, Oct 25, 2018, 12:05 PM Alberto Valverde <notifications@github.com>
wrote:

> The command which worked for @nh2 <https://github.com/nh2> :
>
> NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/88ae8f7d.tar.gz nix-build -E 'let pkgs = (import <nixpkgs> {}).pkgsMusl; in pkgs.hello.overrideDerivation(_: {CFLAGS="-fuse-ld=gold -fPIE -pie";})'
>
> Failed in my machine :( Same error as always:
>
> checking whether the C compiler works... no
> configure: error: in `/build/hello-2.10':
> configure: error: C compiler cannot create executables
> See `config.log' for more details
> builder for '/nix/store/g6m7i019af8p838ldzv4jlfxds40fw2g-hello-2.10.drv' failed with exit code 77
> error: build of '/nix/store/g6m7i019af8p838ldzv4jlfxds40fw2g-hello-2.10.drv' failed
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433130597>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAx4si-ezr7zcBqzmca4l5NjTCIlH7jiks5uoe9wgaJpZM4X4kDl>
> .
>
