From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Mon, 11 Nov 2019 09:44:43 +0000
Message-ID: <67970.c552368657@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-552368657
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that systemd services set limits through

https://jlk.fjfi.cvut.cz/arch/manpages/man/systemd-system.conf.5 and
explicitly ignore the values set by pam (
https://wiki.archlinux.org/index.php/Limits.conf)

On Mon, Nov 11, 2019, 09:36 David Kleuker <notifications@github.com> wrote:

> I tested with extremely high values, but still got *Too many open files*
> issues.
>
>   # same as /proc/sys/fs/nr_open
>   # maybe try also unlimited
>   security.pam.loginLimits = [
>     { domain = "*"; item = "nofile"; type = "soft"; value = "1073741816"; }
>     { domain = "*"; item = "nofile"; type = "hard"; value = "1073741816"; }
>   ];
>
> fs.file-max not set since it's already 9223372036854775807 by default.
>
> I have set that in the container host. I don't think i have to set
> anything special in the container since i have only 3 services running.
>
> I have to look how the limits are actually for the users that having this
> issues. Debugging takes a lot of time i don't have right now.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/67970?email_source=notifications&email_token=AAEZNIYUGV6XMANULPSETWDQTEKRNA5CNFSM4ITANJYKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEDWBX2I#issuecomment-552344553>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI5PVAKEPPKYL44C77LQTEKRNANCNFSM4ITANJYA>
> .
>
