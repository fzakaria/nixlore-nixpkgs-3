From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix broken on darwin
Date: Sat, 17 Nov 2018 14:46:22 +0000
Message-ID: <49781.c439622400@nixpkgs.nixlore.dev>
In-Reply-To: <49781@nixpkgs.nixlore.dev>
References: <49781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49781#issuecomment-439622400
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaxDaten The output of nix-channel --list isn't complete. But if you named the channel nixpkgs-unstable you then have to use that as the prefix.

```sh
$ nix-env -iA nixpkgs-unstable.cabal2nix
```

And with this you can query the current version of channels on your system.

```sh
$ nix-env -p ~/.nix-defexpr/channels -q
nixpkgs-unstable-19.03pre159144.0249f7d48af
$ nix-env -p /nix/var/nix/profiles/per-user/root/channels -q  # only for multi-user
nixos-18.09.1228.a4c4cbb613c
```
