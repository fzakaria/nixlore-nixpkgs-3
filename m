From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon.nix: Add option nix.registry
Date: Mon, 14 Feb 2022 14:39:25 +0000
Message-ID: <84125.c1039162746@nixpkgs.nixlore.dev>
In-Reply-To: <84125@nixpkgs.nixlore.dev>
References: <84125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84125#issuecomment-1039162746
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Thank you for the response and thank you for bringing the awesomeness that is Nix/NixOS to the world.

I read your blog post, that is where I saw that it was possible to configure the registry and when it didn't work I tracked it down in the code to this MR. 

I don't currently have my NixOS configuration set up as a flake, so I think I would have to switch to a flake-based system config to do this. This was my plan anyways, but I was just starting to experiment with flakes to replace `shell.nix` development environments.

Regarding pure-evaluation: I see that `nix develop --impure` works, but I don't understand why. The help for `--impure` says "Allow access to mutable paths and repositories", but `/nix/store/nv5hy4qdqv1cqlhqg8wv3lpvjqn6jpdx-nixos-21.11.335443.e84444b14cc/nixos/flake.nix` is not mutable. Why is this considered to be impure?
