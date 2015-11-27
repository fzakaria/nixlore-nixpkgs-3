From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: apply wrapper to all packages in python.buildEnv extraLibs
Date: Fri, 27 Nov 2015 10:09:36 +0000
Message-ID: <11147.c160104324@nixpkgs.nixlore.dev>
In-Reply-To: <11147@nixpkgs.nixlore.dev>
References: <11147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11147#issuecomment-160104324
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
with import <nixpkgs> {};

( pkgs.python34.buildEnv.override  {
  extraLibs = with pkgs.python34Packages; [  toolz ipython];
}).env
```
and
```
nix-shell --run "ipython -c 'import toolz'" --pure
```
or
```
nix-shell --run "ipython3 -c 'import toolz'" --pure
```
Both should be the same here.
