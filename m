From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell developPackage error: creating directory '/nix/var
Date: Fri, 31 Aug 2018 04:57:18 +0000
Message-ID: <45775.c417551710@nixpkgs.nixlore.dev>
In-Reply-To: <45775@nixpkgs.nixlore.dev>
References: <45775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45775#issuecomment-417551710
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering thanks for trying.
I tried on upstream nixos-unstable with the same result. My haskell overlay just consists in       `zeromq4-haskell = prev.haskell.lib.dontCheck hprev.zeromq4-haskell;`so I doubt it's responsible for the error.
You might be able to reproduce by cloning https://github.com/teto/netlink_pm and running `nix-shell shell-develop.nix` in the root folder. This repository is a huge mess as I try to convert a python script in haskell and learning about the haskell/nix quirks.
