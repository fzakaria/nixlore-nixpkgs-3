From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Gnome 3.12
Date: Tue, 20 May 2014 10:01:25 +0000
Message-ID: <2694.c43607189@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694#issuecomment-43607189
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a problem with this branch that seems related to some misunderstanding of newScope and merging of options on my side. Set this in the configuration.nix:

```
  services.xserver = {
    enable = true;
    displayManager.lightdm.enable = true;
    desktopManager.gnome3.enable = true;
  };

  environment.gnome3.packageSet = pkgs.gnome3_12;
```

With nixos-rebuild you get:

```
building the system configuration...
error: Package ‘python3.3-pyspotify-1.11’ in ‘/home/lethal/nixpkgs/pkgs/top-level/python-packages.nix:8920’ has an unfree license, refusing to evaluate. You can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this. If you use Nix standalone, you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix or pass
  --arg config '{ allowUnfree = true; }'
on the command line.
(use `--show-trace' to show detailed location information)
```

This is related to `python3Packages = python33Packages;` here: https://github.com/lethalman/nixpkgs/blob/08e46e4669686bf5cb2366b5e7ef1dd998885855/pkgs/desktops/gnome-3/3.12/default.nix#L12

In fact, setting `python3Packages = python33Packages;` in all-packages.nix does not raise this problem.

Also note that the closure of the drvs in nixos-rebuild dry-run when allowing unfree packages does not contain any reference to spotify.

Also note that nix-build of nixos/tests/gnome3_12.nix does not raise the problem either.
