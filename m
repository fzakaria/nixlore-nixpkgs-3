From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Sun, 12 Apr 2020 11:02:12 +0000
Message-ID: <81459.c612597520@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#issuecomment-612597520
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I am currently on `FreeBSD freebsd 13.0-CURRENT`.
> > > > When I run `nix-build` it fails however:
> > > > ```
> > > > $ truss -o /tmp/trace -f nix-build -A curl
> > > > ```
> > > >
> > > >
> > > > [trace.txt](https://github.com/NixOS/nixpkgs/files/4403742/trace.txt)
> > > > I will have a deeper look later.
> > >
> > >
> > > Seems like following is the culprit:
> > > ```
> > > 46107: setuid(0x3e9)				 = 0 (0x0)
> > > 46107: kill(-1,SIGKILL)				 ERR#1 'Operation not permitted'
> > > ```
> > >
> > >
> > > Did you try building it in multi-user/daemon mode ? or single-user ?
> > > I guess you are not able to build `stdenv` either ? Also could you share the build output (stdout/stderr, or from `/nix/var/log/`) ?
> >
> >
> > It fails both in single-user mode and with nix-daemon:
> > ```
> > root@freebsd:~ # nix-daemon
> > accepted connection from pid <unknown>, user root (trusted)
> > error: cannot kill processes for uid '1001': Operation not permitted
> > accepted connection from pid <unknown>, user root (trusted)
> > error: cannot kill processes for uid '1001': Operation not permitted
> > ```
>
> This is interesting. I'm testing it in `12.1-RELEASE` and had no such issue. I wonder if you have some fancy security setting enabled in `13-CURRENT`. Could you maybe try it with `12.1-RELEASE` ?

I am using the official qemu image without any non-standard modifications.
