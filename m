From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ibus: binding fixes
Date: Sat, 01 Jun 2019 20:26:57 +0000
Message-ID: <62392.c497975200@nixpkgs.nixlore.dev>
In-Reply-To: <62392@nixpkgs.nixlore.dev>
References: <62392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62392#issuecomment-497975200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like the issue is somewhere else, the overrides from `ibus` are not even added to the env:
```ShellSession
$ ls -l $(nix-build -E 'with import <nixpkgs> {}; (python3.withPackages (p: [p.pygobject3 ibus]))')/lib/python3.7/site-packages
total 44
…
lrwxrwxrwx 1 root root 101 Jan  1  1970 gi -> /nix/store/7shmlh3agdy31hhh0da2bhk9zzzpg7gp-python3.7-pygobject-3.32.1/lib/python3.7/site-packages/gi
…
```
