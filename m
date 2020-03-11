From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Wed, 11 Mar 2020 10:16:55 +0000
Message-ID: <82192.c597550208@nixpkgs.nixlore.dev>
In-Reply-To: <82192@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#issuecomment-597550208
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## How to test the PR

1. Change your NIX_PATH to point to this PR.
2. Add the following entries in your NixOS configuration:
```nix
{ pkgs, ... }:
{
  services.foldingathome.enable = true;
  environment.systemPackages = with pkgs; [ fahviewer fahcontrol ];
}
```
3. `nixos-rebuild switch`
4. Run `FAHControl` and look at the logs. You might also want to configure your Team ID to 236565 :)

The Covid-19 research happens in the "Any Disease" group, it doesn't look like it's possible to select it specifically.
