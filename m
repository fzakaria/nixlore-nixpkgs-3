From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-install using other channels
Date: Sat, 24 Feb 2018 02:03:14 +0000
Message-ID: <35362.c368188540@nixpkgs.nixlore.dev>
In-Reply-To: <35362@nixpkgs.nixlore.dev>
References: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362#issuecomment-368188540
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you use something like `import <nixos-unstable>` the label between the brackets refers to the labels such as `nixpkgs` and `nixos-config` in `NIX_PATH`. Assuming you have NixOS stable and unstable channels, have you tried something like this:
```
[root@nixos:~]# nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable

[root@nixos:~]# export NIX_PATH="nixos-unstable=/nix/var/nix/profiles/per-user/root/channels/nixos-unstable/nixpkgs:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels/"

[root@nixos:~]# nixos-install
```
The idea here is that `<nixpkgs>` refers to the channel named _nixos_ (which would be the stable channel) and `<nixos-unstable>` refers to the channel named _nixos-unstable_.
