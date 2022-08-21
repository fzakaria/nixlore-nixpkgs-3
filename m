From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS setuid wrapper prevent running sudo in user namespace
Date: Sun, 21 Aug 2022 16:18:08 +0000
Message-ID: <42117.c1221576691@nixpkgs.nixlore.dev>
In-Reply-To: <42117@nixpkgs.nixlore.dev>
References: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-1221576691
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created an [FHS environment](https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments) so that I could run some `#!/bin/bash` scripts, and I ran into this bug. The workaround that I came up with is to have the user run
```bash
sudo nix-shell
```
, and then, once the shell starts, run
```bash
sudo -u <their-username> bash
```
[I also created an example implementation of this workaround.](https://gist.github.com/Jayman2000/366d389f5d54cc3ea762e0a7b142dfe9)
