From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain paths don't link if multi outputs are used
Date: Wed, 24 Jul 2019 12:46:33 +0000
Message-ID: <65325.c514617048@nixpkgs.nixlore.dev>
In-Reply-To: <65325@nixpkgs.nixlore.dev>
References: <65325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65325#issuecomment-514617048
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU Info requires an index (```install-info```) to work correctly so you need some way to generate the ```dir``` index declaratively. There are a few solutions available:

- home-manager's info module (https://github.com/rycee/home-manager/blob/master/modules/programs/info.nix) via ```programs.info.enable``` and ```home.packages```
- NixOS's documentation module (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/documentation.nix) via ```environment.systemPackages```
- The ad-hoc Nixpkgs way: https://nixos.org/nixpkgs/manual/#sec-gnu-info-setup
