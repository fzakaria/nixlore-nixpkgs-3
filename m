From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locate: `/var/cache/locatedb': No such file or directory
Date: Sat, 24 Jun 2017 23:08:58 +0000
Message-ID: <17397.c310871124@nixpkgs.nixlore.dev>
In-Reply-To: <17397@nixpkgs.nixlore.dev>
References: <17397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17397#issuecomment-310871124
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I would not close this yet since `updatedb` still needs `/var/cache` to be present (that's the issue that landed me here).

I am using
```
$ nixos-version
17.03.1395.9b948ea439 (Gorilla)
$ nix-env --version
nix-env (Nix) 1.11.11
```
and had to create `/var/cache` manually to make `updatedb` happy.
