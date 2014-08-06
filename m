From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix 'Getting Nixpkgs' documentation
Date: Wed, 06 Aug 2014 20:29:37 +0000
Message-ID: <3480.c51392489@nixpkgs.nixlore.dev>
In-Reply-To: <3480@nixpkgs.nixlore.dev>
References: <3480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3480#issuecomment-51392489
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full transcript below. Note that I started with a clean /nix/, no .nix-\* files in my home directory (essentially rm -rf /nix/\* $HOME/.nix*) and a fresh shell.
```
[root@calvin ~]# bash <(curl https://nixos.org/nix/install)
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1321  100  1321    0     0   6246      0 --:--:-- --:--:-- --:--:--  6260
downloading Nix binary tarball for x86_64-linux from `https://nixos.org/releases/nix/nix-1.7/nix-1.7-x86_64-linux.tar.bz2'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 67.1M  100 67.1M    0     0  1790k      0  0:00:38  0:00:38 --:--:-- 1830k
unpacking binary tarball...
warning: installing Nix as root is not recommended
performing a single-user installation of Nix...
copying Nix to /nix/store..........................
initialising Nix database...
creating /root/.nix-profile
installing `nix-1.7'
building path(s) `/nix/store/xxhdgml3rshn8mkaqxb86gp4r276sp9d-user-environment'
created 6 symlinks in user environment
downloading Nix expressions from `http://nixos.org/releases/nixpkgs/nixpkgs-14.10pre46622.d5b5d76/nixexprs.tar.xz'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3571k  100 3571k    0     0   886k      0  0:00:04  0:00:04 --:--:--  887k
unpacking channels...
created 2 symlinks in user environment

Installation finished!  To ensure that the necessary environment
variables are set, please add the line

  . /root/.nix-profile/etc/profile.d/nix.sh

to your shell profile (e.g. ~/.profile).
[root@calvin ~]# echo '. /root/.nix-profile/etc/profile.d/nix.sh' >> .profile
[root@calvin ~]# . /root/.nix-profile/etc/profile.d/nix.sh
[root@calvin ~]# nix-channel --add https://nixos.org/channels/nixpkgs-unstable
[root@calvin ~]# nix-channel --update
/root/.nix-profile/bin/nix-channel: unable to check `https://nixos.org/channels/nixpkgs-unstable'
[root@calvin ~]# 
```
