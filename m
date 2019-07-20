From: "aexoxea" <aexoxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Sat, 20 Jul 2019 09:32:47 +0000
Message-ID: <65015.c513452716@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-513452716
X-GitHub-Login: aexoxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @feijoas,

You're welcome. The relevant part of my config is:
```
nix.package = pkgs.stable.nixStable;

nixpkgs.config.packageOverrides = pkgs: {
    stable = import <nixos-stable> {
        config = config.nixpkgs.config;
    };
};
```
This is based on an approach documented in NixOS Wiki:
https://nixos.wiki/wiki/Cheatsheet#Upgrading_individual_packages_to_a_different_channel

**NB 1:** This first requires that the `19.03` channel be added as "nixos-stable" and the channels refreshed, otherwise it won't evaluate.

**NB 2:** While this is working for me, I lack the knowledge to say whether this might cause other issues down the line, since I don't know to what extent Nix can be considered "like just another package" on a NixOS system.
