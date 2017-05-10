From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox sync module broken (fails to build)
Date: Wed, 10 May 2017 11:16:57 +0000
Message-ID: <25530.c300451655@nixpkgs.nixlore.dev>
In-Reply-To: <25530@nixpkgs.nixlore.dev>
References: <25530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25530#issuecomment-300451655
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At e33848568d3321c4f042d8352168a8cf006646e6 it fails with
```
$ nix-build -A python.pkgs.syncserver
error: Package ‘python2.7-umemcache-1.6.3’ in ‘/home/freddy/Data/Data/Code/libraries/nixpkgs/pkgs/top-level/python-packages.nix:25731’ is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```
@nbp @lsix you last touched syncserver. Are you maintaining it or can we drop it?
