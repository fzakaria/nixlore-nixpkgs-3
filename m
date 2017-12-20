From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Wed, 20 Dec 2017 03:53:12 +0000
Message-ID: <32881.c352957864@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-352957864
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many games on steam come with certain dependencies and I think it is not always the right choice to "force" a depdency onto all steam users under nixos.

It is (almost?) always right. I would want for Steam to work out of the box. If you know any games that are missing dependencies, please tell.

You can add dependencies via `extraPkgs` option, see https://github.com/NixOS/nixpkgs/pull/26190.

Here is a practical example:
```
nix-build -E "with import <nixpkgs> {}; steam.override { extraPkgs = [ dosbox ]; };
```
This will build Steam with DOSBox in its environment.
