From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-copy-closure problem was really a user nixos setup problem!
Date: Wed, 18 Mar 2015 19:14:59 +0000
Message-ID: <6879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6879
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm trying to copy a closure from a nixos box to another but I'm unable to make it work.

I've built a new `haskellPackages.xmonad` (0.12) on my lenovo machine and I want to copy the closure on my dagobah machine.

``` sh
# tony at lenovo in ~/repo/perso/nixpkgs on git:update-xmonad x [20:05:23]
$ nix-copy-closure --to tony@dagobah  /nix/store/d5vgamnf1hhqd8pz8xp9vnasj4kv7xz8-haskell-xmonad-ghc7.8.4-0.12-shared
zsh:1: command not found: nix-store
unable to connect to ‘tony@dagobah’; falling back to old closure copying method
zsh:1: command not found: nix-store
Died at /nix/store/ffig6yaggbh12dh9y5pnf1grf5lqyipz-nix-1.8/lib/perl5/site_perl/5.20.1/x86_64-linux-thread-multi/Nix/CopyClosure.pm line 100.
```

Note:
- both machines are on nixos 14.12 
- lenovo and dagobah are on the same network and see each other
- I connect from lenovo to dagobah
- I use ssh-agent and ssh connection is ok:

``` sh
# tony at lenovo in ~/repo/perso/nixpkgs on git:update-xmonad x [20:09:58]
$ ssh tony@dagobah
Last login: Wed Mar 18 19:38:31 2015 from 192.168.0.15
Syndaemon already running...
 ____________________________________
 / I wonder if I should put myself in \
 \ ESCROW!!                           /
  ------------------------------------
          \   ^__^
           \  (oo)\_______
              (__)\       )\/\
                   ||----w |
                   ||     ||

# tony at dagobah in ~ [20:10:04]
$
```

Is there something I do wrong?

Thanks.

Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6879
