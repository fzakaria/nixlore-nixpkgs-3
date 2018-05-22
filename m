From: "Steell" <Steell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -qaP lists package that doesn't appear in <nixpkgs>
Date: Tue, 22 May 2018 03:23:15 +0000
Message-ID: <40865.c390850799@nixpkgs.nixlore.dev>
In-Reply-To: <40865@nixpkgs.nixlore.dev>
References: <40865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40865#issuecomment-390850799
X-GitHub-Login: Steell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing `<nixpkgs-unstable>` as available.
```
$ nix repl
nix-repl> <nixpkgs>
/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

nix-repl> <nixos>
/nix/var/nix/profiles/per-user/root/channels/nixos

nix-repl> <nixos-unstable>
/nix/var/nix/profiles/per-user/root/channels/nixos-unstable

nix-repl> <nixpkgs-unstable>
error: file 'nixpkgs-unstable' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1

$ nix-channel --list
nixpkgs-unstable https://nixos.org/channels/nixpkgs-unstable

$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-18.03
nixos-unstable https://nixos.org/channels/nixos-unstable
```
