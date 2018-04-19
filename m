From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Thu, 19 Apr 2018 12:50:24 +0000
Message-ID: <38522.c382721899@nixpkgs.nixlore.dev>
In-Reply-To: <38522@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#issuecomment-382721899
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Interesting, very good point. Some excerpts from nixpkgs/lib:

https://github.com/NixOS/nixpkgs/blob/12ce0db1bffb048fbf81a852aed7240aedc31757/nixos/lib/build-vms.nix#L1-L6

https://github.com/NixOS/nixpkgs/blob/12ce0db1bffb048fbf81a852aed7240aedc31757/nixos/lib/eval-config.nix#L25-L27

This is the whole file:
https://github.com/NixOS/nixpkgs/blob/12ce0db1bffb048fbf81a852aed7240aedc31757/nixos/lib/from-env.nix#L1-L4

https://github.com/NixOS/nixpkgs/blob/12ce0db1bffb048fbf81a852aed7240aedc31757/nixos/lib/utils.nix#L1-L3

I think all of these could be implemented by extending lib. I'm not 100% sure how to handle the `pkgs` argument though, since that's not really a thing in `nixpkgs/lib`.
