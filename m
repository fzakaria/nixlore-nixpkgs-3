From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrangel broken
Date: Sun, 10 May 2020 19:58:13 +0000
Message-ID: <87511.c626381092@nixpkgs.nixlore.dev>
In-Reply-To: <87511@nixpkgs.nixlore.dev>
References: <87511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87511#issuecomment-626381092
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a recent update solved the issue.

```
$ sdrangel
Illegal instruction (core dumped)

$ nix-env -iA nixos.sdrangel
replacing old 'sdrangel-4.11.12'
installing 'sdrangel-4.11.12'
building '/nix/store/...-user-environment.drv'...
created ... symlinks in user environment

$ sdrangel
2020-05-10 21:55:58.471 (W) Attribute Qt::AA_EnableHighDpiScaling must be set before QCoreApplication is created.
...
```
