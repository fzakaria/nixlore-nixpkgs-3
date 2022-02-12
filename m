From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon.nix: Add option nix.registry
Date: Sat, 12 Feb 2022 10:15:40 +0000
Message-ID: <84125.c1037107881@nixpkgs.nixlore.dev>
In-Reply-To: <84125@nixpkgs.nixlore.dev>
References: <84125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84125#issuecomment-1037107881
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I might have made a bit of progress.

I tried this and now at least the build works:
```nix
{
  # ...
  nix.registry.nixpkgs.flake.outPath = toString <nixpkgs>;
}
```
But when using `nixpkgs` as an input in a flake I get this error:
```sh
$ nix develop                                                                                                                                                                                
warning: Git tree '/home/matt/projectxyz' is dirty
error: access to path '/nix/store/nv5hy4qdqv1cqlhqg8wv3lpvjqn6jpdx-nixos-21.11.335443.e84444b14cc/nixos/flake.nix' is forbidden in restricted mode
```
