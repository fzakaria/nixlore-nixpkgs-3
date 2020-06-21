From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Sun, 21 Jun 2020 08:43:06 +0000
Message-ID: <55678.c647098622@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-647098622
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still don't work.

@7c6f434c with your example, i get this error where my nixpkgs is current stable at 6a99d5d6485bf29f948bef0127b1a2904e1d7589.

```
[davidak@gaming:~]$ nix-instantiate /home/davidak/code/nixpkgs/nixos/ -A config.environment.systemPackages -I nixos-config=/tmp/a.nix
error: attribute 'name' missing, at /tmp/a.nix:5:82
(use '--show-trace' to show detailed location information)
```

when i change `pkg.name` to `pkg.pname`:

```
[davidak@gaming:~]$ nix-instantiate /home/davidak/code/nixpkgs/nixos/ -A config.environment.systemPackages -I nixos-config=/tmp/a.nix
error: attribute 'pname' missing, at /tmp/a.nix:5:82
```

the documentation is different now, but that also don't work:

```
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "steam"
    "steam-original"
    "steam-runtime"
  ];
```

```
[root@gaming:/home/davidak]# nixos-rebuild switch
building Nix...
building the system configuration...
error: Package ‘steam’ in /nix/store/a5inn8qk5sa8dgc0zbb6llprcj4rw16a-nixos-20.03.2141.8b071be7512/nixos/pkgs/games/steam/steam.nix:34 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

but the same works with `nix-instantiate`:

```
[davidak@gaming:~]$ nix-instantiate /home/davidak/code/nixpkgs/nixos/ -A config.environment.systemPackages -I nixos-config=/tmp/a.nix
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/ln6a39335x7qwn2vqdx8zgadhil6jsvs-steam.drv
/nix/store/pmsygkivhy5agw9kz6r1nmbfizkdakfy-steam-run.drv
/nix/store/m7n94rpiswkn8z125rpi5ywm6b3qjcbw-nixos-container.drv
```

```
[davidak@gaming:~]$ cat /tmp/a.nix
{pkgs, lib,  config, ...}: {
# required for steam https://nixos.wiki/wiki/Steam
hardware.opengl.driSupport32Bit = true;
hardware.pulseaudio.support32Bit = true;
#nixpkgs.config.allowUnfreePredicate = (pkg: builtins.elem (builtins.parseDrvName pkg.pname).name [ "steam" ]);
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "steam"
    "steam-original"
    "steam-runtime"
  ];

# install packages
environment.systemPackages = with pkgs; [
        steam
        steam-run
];
}
```
that's very strange...
