From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Wed, 21 Feb 2018 00:24:49 +0000
Message-ID: <24717.c367169823@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-367169823
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I actually meant was some way to get nix to install the symlink

This will work for installing tmux (you can set p to anything):
```
nix-env -i $(nix-instantiate --no-gc-warning -E 'with import <nixpkgs> {}; let p = tmux; in buildEnv { inherit (p) name; paths = [ p ]; extraOutputsToInstall = [ "man" ]; }')
```
But, we definitely need a real solution to this.
