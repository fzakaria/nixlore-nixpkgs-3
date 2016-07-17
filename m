From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: help does not function in --pure shell
Date: Sun, 17 Jul 2016 10:00:18 +0000
Message-ID: <17034.c233174343@nixpkgs.nixlore.dev>
In-Reply-To: <17034@nixpkgs.nixlore.dev>
References: <17034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17034#issuecomment-233174343
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--pure` means nothing will be in the environment except `stdenv` and `python`. Neither of them have `less` as dependency.

```
$ nix-shell -p stdenv --pure

[nix-shell:~]$ less
bash: less: command not found
```
