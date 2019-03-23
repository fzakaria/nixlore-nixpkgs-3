From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bleachbit: 2.0 -> 2.2
Date: Sat, 23 Mar 2019 04:38:56 +0000
Message-ID: <58152.c475838776@nixpkgs.nixlore.dev>
In-Reply-To: <58152@nixpkgs.nixlore.dev>
References: <58152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58152#issuecomment-475838776
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 22 Mar 2019 19:09:29 -0700, worldofpeace <notifications@github.com> wrote:
> worldofpeace commented on this pull request.
>
>
>
> >    doCheck = false;
>
>    postInstall = ''
> -    mkdir -p $out/bin
> -    cp bleachbit.py $out/bin/bleachbit
> -    chmod +x $out/bin/bleachbit
> -
> -    substituteInPlace $out/bin/bleachbit --replace "#!/usr/bin/env python" "#!${pythonPackages.python.interpreter}"
> +    make install SHELL=${stdenv.shell} prefix=${placeholder "out"}
>
> Can't you drop this entirely and just use `makeFlags`?

Not AFAICT? Normally yes (and wouldn't need to set SHELL ourselves) but
I don't see a way to do that here.

If that seems wrong or it works for you LMK haha :).

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/58152#pullrequestreview-218021767Non-text part: text/html
