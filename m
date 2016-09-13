From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting unFree for overriden, pinned packages
Date: Tue, 13 Sep 2016 01:29:53 +0000
Message-ID: <18527.c246546644@nixpkgs.nixlore.dev>
In-Reply-To: <18527@nixpkgs.nixlore.dev>
References: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527#issuecomment-246546644
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked closely to the original issue...

The following works for me:
``` nix
let pkgs = import <nixpkgs> {}; in
let
  inherit (pkgs) callPackage;
  fetchNixPkgs = { rev, sha256 }:
  pkgs.fetchFromGitHub {
    inherit sha256 rev;
    owner = "jokogr";
    repo = "nixpkgs";
  };
  pinnedPkgs = import (fetchNixPkgs {
    rev = "b4e2b6bc6aac50094dad02a01d34d0aaca7eb3f4";
    sha256 = "03c54sfnkrcp833wd9xq98lf5f4rq32mibpzlc1chypj52kmvgy8";
  }) {};
in {
  inherit (pinnedPkgs) texlive idea;
}
```
```
rasen@Larry ~ % nix-build try.nix -A idea.idea-ultimate
... works ok
rasen@Larry ~ % nix-env -f try.nix -iA idea.idea-ultimate
... works ok
rasen@Larry ~ % cat ~/.nixpkgs/config.nix
{
  allowUnfree = true;
  useChroot = true;
}
```
(I believe, that's mostly because I use nix-build/nix-env and not nixos-rebuild.)

If I understand correctly, you're using this config as part of you `nixos/configuration.nix`. If so, could you please post a minimal complete example, so I could reproduce the issue?
