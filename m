From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git and SSL do not work in nix-shell
Date: Wed, 03 Jul 2019 01:35:31 +0000
Message-ID: <64212.c507903640@nixpkgs.nixlore.dev>
In-Reply-To: <64212@nixpkgs.nixlore.dev>
References: <64212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64212#issuecomment-507903640
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only able to reproduce this if i add `--pure` to the command

```
$ nix-shell -p git --pure

[nix-shell:~/projects/nixpkgs]$ git fetch
fatal: unable to access 'https://github.com/NixOS/nixpkgs.git/': SSL certificate problem: unable to get local issuer certificate
```
```
$ nix-shell -p git

[nix-shell:~/projects/nixpkgs]$ git fetch

[nix-shell:~/projects/nixpkgs]$
```
