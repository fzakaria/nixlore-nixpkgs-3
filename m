From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Mon, 30 Mar 2020 15:35:19 +0000
Message-ID: <81459.c606073668@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#issuecomment-606073668
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently on `FreeBSD freebsd 13.0-CURRENT`.
> When I run `nix-build` it fails however:
> 
> ```
> $ truss -o /tmp/trace -f nix-build -A curl
> ```
> 
> [trace.txt](https://github.com/NixOS/nixpkgs/files/4403742/trace.txt)
> 
> I will have a deeper look later.

Seems like following is the culprit:

    46107: setuid(0x3e9)				 = 0 (0x0)
    46107: kill(-1,SIGKILL)				 ERR#1 'Operation not permitted'


Did you try building it in multi-user/daemon mode ? or single-user ?

I guess you are not able to build `stdenv` either ? Also could you share the build output (stdout/stderr, or from `/nix/var/log/`) ?
