From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Sun, 17 Jan 2016 01:51:23 +0000
Message-ID: <10950.c172283987@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-172283987
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try [this branch](https://github.com/abbradar/nixpkgs/commits/mesa-steam) with this `test.nix` (as in old guide):

```
{ pkgs ? import ./. { } }:
pkgs.steam.override { withMesa = true; }
```

This will have a non-trivial amount of rebuilding, but should be the proper fix of your problem.
