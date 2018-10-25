From: "albertov" <albertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces invalid executables when Musl is used as a libc
Date: Thu, 25 Oct 2018 12:07:53 +0000
Message-ID: <49071.c433025158@nixpkgs.nixlore.dev>
In-Reply-To: <49071@nixpkgs.nixlore.dev>
References: <49071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433025158
X-GitHub-Login: albertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same case that happens in my VM I think. If you try to compile
a simple C program inside the nix-shell of hello with -static-libgcc then
the produced executable should work, for some reason.

Its really curious that on my bare metal machine ld.gold just bails. I’ve
seen the gcc, binutils and musl derivations are the same on both machines
yet they behave differently.

Are you running it inside a VM?

On Thu, 25 Oct 2018 at 13:51, Niklas Hambüchen <notifications@github.com>
wrote:

> I see, in config.log:
>
> configure:4154: checking whether we are cross compiling
> configure:4162: gcc -o conftest -fuse-ld=gold   conftest.c  >&5
> configure:4166: $? = 0
> configure:4173: ./conftest
> ./configure: line 4175: 14393 Segmentation fault      ./conftest$ac_cv_exeext
> configure:4177: $? = 139
> configure:4184: error: in `/tmp/nix-build-hello-2.10.drv-0/hello-2.10':
> configure:4186: error: cannot run C compiled programs.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433020901>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA00C7t2_w5o4zz8NUSI1WomtU60MZPAks5uoaW6gaJpZM4X4kDl>
> .
>
