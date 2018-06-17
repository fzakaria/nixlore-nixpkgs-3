From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs NIX_PATH issue?
Date: Sun, 17 Jun 2018 14:17:28 +0000
Message-ID: <42131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42131
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `emacs` is modifying my nix environment in some way, causing
problems for (at least) the haskell stack tool. Of course, it might be
something entirely different

``` example
$ realpath $(which emacs)
/nix/store/31aw9v9bkrl6686lb83jad1iii2gjr08-emacs-25.3/bin/emacs
```

From within emacs:

``` example
$ stack path --project-root
warning: Nix search path entry 'nixpkgs' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:14
```

``` example
$ echo $NIX_PATH
nixpkgs
```

From my shell

``` example
$ stack path --project-root
/home/simendsjo/code/tmp/aoeu
```

``` example
$ echo $NIX_PATH
nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```

I haven't overridden any emacs stuff in my configuration. My
configuration file is pretty much (although with more packages)

``` example
environment.systemPackages = with pkgs; [
  emacs
];
```

I've tried removing all custom channels, without any luck:

``` example
$ nix-channel --list
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-18.03
```

``` example
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv
copying path '/nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.49, NixOS, 18.03.132687.14c248a4ab7 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(simendsjo): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42131
