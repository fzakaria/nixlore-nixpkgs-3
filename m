From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 25 Jul 2018 10:23:10 +0000
Message-ID: <41340.c407708131@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-407708131
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the underlying issue of setup-hooks being triggered 6 times per dependency is still there, but I think "argument list too long" is "fixed" for now (as in, the limit isn't reached).

```
$ on master
$ nix-shell -A inkscape --run "env | grep NIX_LDFLAGS | wc -m"
4672

$ on (HEAD detached at f68920176c2)
$ nix-shell -A inkscape --run "env | grep NIX_LDFLAGS | wc -m"
9112
```
