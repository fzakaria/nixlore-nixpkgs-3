From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Fri, 16 Nov 2018 21:10:06 +0000
Message-ID: <50427.c439528185@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439528185
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-channel --list

$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

$ tree ~/.nix-defexpr/
/home/zimbatm/.nix-defexpr/
├── channels_root -> /nix/var/nix/profiles/per-user/root/channels
└── nixpkgs-compat
    └── nixpkgs -> /nix/var/nix/profiles/per-user/root/channels/nixos

$ nix search hello
warning: using cached results; pass '-u' to update the cache
* nixpkgs.gnome3.iagno (iagno-3.28.0)
  Computer version of the game Reversi, more popularly called Othello

* nixpkgs.hello (hello)
  A program that produces a familiar, friendly greeting
[...]
$ nix-env -iA nixpkgs.hello
installing 'hello-2.10'
```

The only issue is `nix-env -qaP` which lists both prefixes:
```
$ nix-env -qaP | head -n 6
nixpkgs._1password                                                       1password-0.5.4
nixos._1password                                                         1password-0.5.4
nixpkgs._2048-in-terminal                                                2048-in-terminal-2017-11-29
nixos._2048-in-terminal                                                  2048-in-terminal-2017-11-29
nixpkgs._20kly                                                           20kly-1.4
nixos._20kly                                                             20kly-1.4
```
