From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: copy systemd-binfmt.service in
Date: Mon, 21 Dec 2015 11:45:44 +0000
Message-ID: <11860.c166279688@nixpkgs.nixlore.dev>
In-Reply-To: <11860@nixpkgs.nixlore.dev>
References: <11860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11860#issuecomment-166279688
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Along with a demo of why this is rad:

``` nix
{ pkgs, ... }:
let pkg = pkgs.wine; in
{
  environment.systemPackages = [ pkg ];
  environment.etc."binfmt.d/wine.conf" = {
    text = ":DOSWin:M::MZ::${pkg}/bin/wine:\n";
  };
}
```

Maybe worthy for inclusion as a module under `nixos/modules/virtualisation`?
