From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Sat, 11 Jul 2015 17:09:00 +0000
Message-ID: <7669.c120645837@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-120645837
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have the same issue:

```
root at borknix-rt in ~bart 
$ mv /nix/var/nix/channel-cache /nix/var/nix/channel-cache.old

root at borknix-rt in ~bart 
$ nix-channel --update
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5724  100  5724    0     0  62.7M      0 --:--:-- --:--:-- --:--:-- 62.7M
these derivations will be built:
  /nix/store/hbdjbnmvydgggikpcfpak30f9a6hagw6-nixos-15.06pre64423.4e5e441.drv
building path(s) ‘/nix/store/5jsk0vllzakakyxz7qjql55ggks416ys-nixos-15.06pre64423.4e5e441’
bzip2: (stdin) is not a bzip2 file.
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: This does not look like a tar archive
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: Exiting with failure status due to previous errors
builder for ‘/nix/store/hbdjbnmvydgggikpcfpak30f9a6hagw6-nixos-15.06pre64423.4e5e441.drv’ failed with exit code 2
error: build of ‘/nix/store/hbdjbnmvydgggikpcfpak30f9a6hagw6-nixos-15.06pre64423.4e5e441.drv’ failed
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.06pre64423.4e5e441//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5580k  100 5580k    0     0   107k      0  0:00:52  0:00:52 --:--:--  195k
unpacking channels...
```

I probably misunderstood @edolstra, cause my channel seems to be not upgraded.
So when I subsequently do:

```
$ nixos-rebuild switch -I nixpkgs=/home/bart/source/nixpkgs
```

I get:

```
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
```

I am on

```
15.06.git.93a8515 (Dingo)
```
