From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP gives ip to bridges
Date: Tue, 03 Sep 2019 19:58:10 +0000
Message-ID: <67966.c527614651@nixpkgs.nixlore.dev>
In-Reply-To: <67966@nixpkgs.nixlore.dev>
References: <67966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67966#issuecomment-527614651
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One fix is mentioned in this comment: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-526193023
I would prefer to disable `DHCP` by default on networking interfaces and then
have people opt in explicitly using `networking.<interface>.useDHCP  = true;`

`nixos-generate-config` should then at install-phase explicitly create generate a `hardware-configuration.nix` with the  interfaces for which DHCP is enabled in the NixOS Config.  e.g. generate:
```nix
# hardware-configuration.nix
{
  # These fields were automatically generated, change the options if you want to have other networking setup for this interface
  networking.ens1.useDHCP = true;
  netwokring.wlp3s1.useDHCP = true;
}
```
   New interfaces like bridges or container interfaces will then not suddenly get DHCP requests out of nowhere which  seems a way saner design to me.  It also unblocks some issues in the `networking.useNetworkd` implementation (See linked issue).

This is a breaking change but I think it is one worth taking as it will make many things more pretty and easier to use and implement. For new users nothing would change, as the `nixos-generate-config` code will automatically generate the networking entires for the user. However for existing users, an explicit migration path needs to be thought of in the release notes.
