From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Tue, 05 May 2015 22:27:25 +0000
Message-ID: <7659.c99250460@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-99250460
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: I _think_ that the `pkgs` attr is akin to `self` in e.g. the haskellngPackages sense; I've seen plenty of examples of this in people's `~/.nixpkgs/config.nix` (annotated with my understanding):

``` nix
{ pkgs }: { # pkgs is the fully configured packages, after overrides
  packageOverrides = super: let self = super.pkgs; in rec { # super is without overrides, self is with
    # ... overrides go here ...
  }
}
```
