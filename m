From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Tue, 17 Sep 2019 17:56:37 +0000
Message-ID: <68897.c532331733@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#issuecomment-532331733
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I myself had a slightly different take on `nixos-rebuild` in the presence of flakes which I am using here: https://github.com/arianvp/nixos-stuff/blob/master/deployments.nix#L15-L46 (Though I'm still implementing the flake part, but the idea of calling `lib.nixosSystem` inside your package definition is the same to what I am doing).  

The idea is that you ou can do:
```
nix run github:arianvp/nixos-stuff:deployments.arianvp-me -c deploy [switch|boot|test] [target*]
```

or in two steps:
```
nix build github:arianvp/nixos-stuff:deployments.arianvp-me
./result/deploy switch

# or deploy remotely
./result/deploy switch  root@arianvp.me
```

E.g. a nixos flake _returns_ a `nixos-rebuild`-like command that can be called instead of having `nixos-rebuild` call `nix build`.  Kind of an inversion of control thing.

Would such a thing be more ergonomic? It would also mean you don't need `nixos-rebuild` on your computer to be able to deploy a nixos derivation.   (Because nixos-rebuild doesn't seem to be exposed as a package in nixpkgs.  so I do this so I can deploy nixos servers from my non-nixos machines)

Of course this is a bit of a backwards incompatible change, but we could also keep the old `nixos-rebuild` for non-flake deployments, and use this "design pattern" for flake-like deployments.

What do you think?
