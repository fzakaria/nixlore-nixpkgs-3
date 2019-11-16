From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS RPi4 after reloading new config would still keep things from the installer config
Date: Sat, 16 Nov 2019 18:44:48 +0000
Message-ID: <73487.c554663466@nixpkgs.nixlore.dev>
In-Reply-To: <73487@nixpkgs.nixlore.dev>
References: <73487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73487#issuecomment-554663466
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some sort of clues right now. The generation in `/boot` is up to date, but the generation in the `FIRMWARE` partition is still the old one. 

I'm thinking a fix would be to change [this line](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image.nix#L115) to `"/boot"`
