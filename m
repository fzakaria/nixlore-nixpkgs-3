From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Wed, 03 May 2017 13:05:31 +0000
Message-ID: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I generally expect _$out/share/man_ to contain the man-pages that come installed with the package, and often that is the case. So for nix-shell I wrote a snippet that concats the MANPATH accordingly. AFAIU this is similar to what NixOS does for profiles. The problem is that not every package seems to install manpages when installed with nix-shell.

### Steps to reproduce
```
$ nix-shell -p tmux tree
these paths will be fetched (0.03 MiB download, 0.08 MiB unpacked):
  /nix/store/dzg9qyyamyl80y1ngyrm6fkjam7y7g1j-tree-1.7.0
fetching path ‘/nix/store/dzg9qyyamyl80y1ngyrm6fkjam7y7g1j-tree-1.7.0’...

*** Downloading ‘https://cache.nixos.org/nar/12qgijxvjqkk4y1fr7gc6znfm392akv23f1kbwgj7hjdgj9irmbq.nar.xz’ to ‘/nix/store/dzg9qyyamyl80y1ngyrm6fkjam7y7g1j-tree-1.7.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 32256  100 32256    0     0  53562      0 --:--:-- --:--:-- --:--:-- 53581

[nix-shell:~]$ tree $(dirname $(which tmux))/.. 
/nix/store/idhifnqv5rsh105y4fpmbf8rk6rvp65c-tmux-2.3/bin/..
├── bin
│   └── tmux
└── share
    └── bash-completion
        └── completions
            └── tmux

4 directories, 2 files
```

## Technical details

* System: Debian 8 / NixOS 17.09pre106299.7f3b857d0d (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.03pre102064.8fcd1a0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25483
