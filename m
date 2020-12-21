From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Mon, 21 Dec 2020 10:05:41 +0000
Message-ID: <55678.c748888605@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-748888605
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no ide why it is always hard to reproduce on unstable then.

```nix
{pkgs, config, ...}: {
# required for steam https://nixos.wiki/wiki/Steam
hardware.opengl.driSupport32Bit = true;
hardware.pulseaudio.support32Bit = true;
nixpkgs.config.allowUnfreePredicate = (pkg: let pkgname = (builtins.parseDrvName pkg.name or pkg.pname).name; in (pkgname == "steam" || pkgs.lib.hasPrefix "steam-" pkgname));

# install packages
environment.systemPackages = with pkgs; [
        steam
        steam-run
];
}

```

```sh
nix-instantiate /home/repos/nixpkgs/nixos -A config.environment.systemPackages -I nixos-config=$PWD/steam.nix
```

Somehow works for me just fine with a moderately out of date (a week or two?) unstable checkout.
