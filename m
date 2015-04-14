From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 16:13:27 +0000
Message-ID: <7272.c92940723@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92940723
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman: First of all, I'd make sure that the Hydra sources are a path and not a string, so that it will end up in the store.

How are you evaluating this configuration? A quick check roughly similar to your `release.nix` above works fine so far:
``` shell-session
$ nix-instantiate --arg hydraSrc /home/aszlig/hydra -E '{ hydraSrc }: (import <nixpkgs/nixos> { configuration = import "${hydraSrc}/hydra-module.nix"; }).vm'                     
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
/nix/store/9a9wszxshrb2f2kahfrmkrsdy4rq98ib-nixos-vm.drv
```
But the last one is using the path as a module argument, so testing that now as well...
