From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-wrap: fix for pypy
Date: Thu, 20 Dec 2018 14:29:24 +0000
Message-ID: <52568.c449017008@nixpkgs.nixlore.dev>
In-Reply-To: <52568@nixpkgs.nixlore.dev>
References: <52568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52568#issuecomment-449017008
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2:
```console
$ nix run '(with import <nixpkgs> {}; python2.withPackages (ps: [ps.virtualenv]))' -c virtualenv --version
[2 built, 1 copied, 0.0 MiB DL]
16.1.0
```
python3:
```console
nix run '(with import <nixpkgs> {}; python3.withPackages (ps: [ps.virtualenv]))' -c virtualenv --version
[4 built, 3 copied (62.8 MiB), 10.9 MiB DL]
16.1.0
```
