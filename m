From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing kdesu
Date: Sun, 20 Aug 2017 21:56:36 +0000
Message-ID: <28426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28426
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting advanced properties on a program/link to start as another user it is throwing the error:

    Sorry - Plasma
    KDEInit could not launch 'kdesu':
    Could not open library 'libkdeinit5_kdesu'.
    Cannot load library /run/current-system/sw/lib/libkdeinit5_kdesu: (/run/current-system/sw/lib/libkdeinit5_kdesu.so: cannot open shared object file: No such file or directory)

![](http://i.imgur.com/0NtVcOa.png)

I tried to install kdesu using:

    [root@nixos:~]# nix-env -qaP kdesu
    nixos.kdeFrameworks.kdesu  kdesu-5.36.0

    [root@nixos:~]# nix-env -iA nixos.kdeFrameworks.kdesu
    replacing old ‘kdesu-5.36.0’
    installing ‘kdesu-5.36.0’
    building path(s) ‘/nix/store/2bn27h5drw0800gk5z2rmwfx78gqbbdc-user-environment’
    created 2209 symlinks in user environment

    [root@nixos:~]# kdesu
    bash: kdesu: command not found

    [root@nixos:~]# which kdesu
    which: no kdesu in (/root/bin:/run/wrappers/bin:/etc/per-user-pkgs/root/bin:/root/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)

I also tried installing `nix-env -iA nixos.kde-cli-tools` but that does not work either.

Any suggestions on how to get kdesu installed on NixOS?

Environment:

    [root@nixos:~]# nixos-version
    17.09pre113100.d25a9f57e3 (Hummingbird)

    [root@nixos:~]# nix-env --version
    nix-env (Nix) 1.11.13

    [root@nixos:~]# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
    "17.09pre113100.d25a9f57e3"

    [root@nixos:~]# grep build-use-sandbox /etc/nix/nix.conf
    build-use-sandbox = false

Stack Overflow link: https://stackoverflow.com/q/45786752/750216

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28426
