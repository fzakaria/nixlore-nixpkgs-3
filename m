From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 26 Apr 2023 17:22:48 +0000
Message-ID: <73323.c1523791028@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1523791028
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @Shawn8901!!

I'm not sure if this is the best approach since I'm new to NixOS but this is how I encapsulated your configuration outside of Flakes:
```nix
{ pkgs, ... }: let
  flake-compat = builtins.fetchTarball "https://github.com/edolstra/flake-compat/archive/master.tar.gz";
  proton-overlay = (import flake-compat {
    src = builtins.fetchTarball "https://github.com/Shawn8901/nix-configuration/archive/master.tar.gz";
  }).defaultNix;
in {
  imports = [
    "${proton-overlay}/modules/nixos/steam-compat-tools.nix"
  ];

  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-overlay.packages.${pkgs.hostPlatform.system}.proton-ge-custom
    ];
  };
}

```
