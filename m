From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Tue, 05 May 2015 15:02:49 +0000
Message-ID: <7659.c99106167@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-99106167
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Does this sound like a reasonable plan forward to you?

``` nix
let 
  annoyance = "Yo, quit using nixos.pkgs; we're unifying the nixpkgs and nixos structures. See https://github.com/NixOS/nixpkgs/issues/7659 for more information.";
in rec {
  nixpkgs = {
    pkgs = builtins.trace annoyance nixpkgs;
    # all the usual nixpkgs stuff
  };
  nixos = nixpkgs;
}
```

(`nixpkgs` and `nixos` are obviously channels instead of nix values, but I wanted a compact representation of the idea)
