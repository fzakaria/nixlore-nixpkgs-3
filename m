From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Thu, 26 Dec 2019 02:29:30 +0000
Message-ID: <76365.c568951851@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568951851
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, How did you generate that tree graph for `root`? I want to do a similar study to `neovim` to figure out at which stage it invokes a late-binding `python3`.

I wrote a shell script which I called "clang++":
```
#!/bin/sh
export PATH=/nix/store/bphckpz24grfyjf93blb83nd6dm15jap-pstree-2.39/bin:/usr/bin:/bin
pstree -p "$$" 2>&1 > /tmp/a
echo "$@" >> /tmp/a
```
Then run root as
```
# chmod +x ./clang++
# PATH=`pwd` path/to/root/bin/root
```
Then just looked up the output in the /tmp/a (in case of ROOT, it eats stdout).
