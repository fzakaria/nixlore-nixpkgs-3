From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inclusion of tests in Python package installations is causing collisions
Date: Sat, 14 Mar 2020 23:18:47 +0000
Message-ID: <81482.c599146694@nixpkgs.nixlore.dev>
In-Reply-To: <81482@nixpkgs.nixlore.dev>
References: <81482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81482#issuecomment-599146694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/81538 has made it's way to master, this now works on master
```
$ nix-build -E 'with import <nixpkgs> { }; python38.withPackages(ps: with ps; [poetry])'
/nix/store/qgn56a6gc5swg8h766vwf0mf0wp9prv3-python3-3.8.2-env
```
