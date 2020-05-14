From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Live Install ISO
Date: Thu, 14 May 2020 19:28:52 +0000
Message-ID: <87839.c628842404@nixpkgs.nixlore.dev>
In-Reply-To: <87839@nixpkgs.nixlore.dev>
References: <87839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87839#issuecomment-628842404
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there is such a configuration in nixpkgs, so you should be able to do this on any machine with Nix installed (instructions based on [this](https://nixos.org/nixos/manual/index.html#sec-building-cd)):

```sh
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs/nixos
nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome.nix default.nix
```

That'll create a `./result` folder with the iso inside.
