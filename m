From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Wed, 13 Feb 2019 08:41:13 +0000
Message-ID: <55678.c463108929@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-463108929
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not fully reproduce on master.

```
{pkgs, config, ...}: {
# required for steam https://nixos.wiki/wiki/Steam
hardware.opengl.driSupport32Bit = true;
hardware.pulseaudio.support32Bit = true;
nixpkgs.config.allowUnfreePredicate = (pkg: builtins.elem (builtins.parseDrvName pkg.name).name [ "steam" ]);

# install packages
environment.systemPackages = with pkgs; [
        steam
        steam-run
];
}
```

```
nix-instantiate /home/repos/nixpkgs/nixos -A config.environment.systemPackages -I nixos-config=/tmp/a.nix
```
```
error: Package ‘steam-original-1.0.0.56’ in /home/repos/nixpkgs/pkgs/games/steam/steam.nix:33 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

And adding `steam-original` and `steam-runtime` indeed helps.
