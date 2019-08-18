From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Sun, 18 Aug 2019 14:04:16 +0000
Message-ID: <24570.c522324901@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-522324901
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that there is an underlying issue here that would be worth investigating if it's possible to fix; as @abbradar summarized above:

> My understanding is that config.users.users.sillyb.home depends on config.users.users because users.users is of type loaOf (submodule user), that is, an attribute set of submodules. So to determine what comes into that attribute set we need to evaluate it until at least keys become known (Nix is not lazy in attribute sets themselves, that is, to get something from a set you need to have the complete set with thunks in values). rpcbind adds a new key to the set, so it's evaluated -- and the ball keeps rolling.

This results in the otherwise-reasonable seeming sequence of operations below becoming a dependency loop:

> - the configuration.nix given above sets the `fileSystems` config option to depend on `config.users.users.sillyb.home`
> - For reasons I don't fully understand, this is depending on all of `config.users.users`.
> - rpcbind.nix contains `mkIf config.services.rpcbind.enable { ... users.extraUsers.rpc = ... }`.  So in order to determine if the rpc user is in users.users, we need to determine if config.services.rpcbind.enable is set.
> - nixos/modules/tasks/filesystems/nfs.nix contains `mkIf (... config.boot.supportedFilesystems) { ... services.rpcbind.enable = true })`.  So to see if rpcbind.enable is set, we need to know what's in supportedFileSystems.
> - But `boot.supportedFilesystems` depends (through a couple function calls in modules/tasks/filesystems.nix) on config.fileSystems; this completes the loop.

So I think this particular issue was resolved by hardcoding a few properties, but it exposes a weakness in the config, that despite all of the lazy infrastructure, sometimes it's not quite lazy enough (in this case, on the keys) to avoid a loop.

One thought that had occurred to me is for the `loaOf (submodule *)` case, rather than having keys exist or not exist, unconditionally create keys, and have a `disabled` flag on the values indicating that they shouldn't be used in the final configuration.  I believe that would resolve the issue, since the set of keys wouldn't depend on configuration; only the `disabled` flag would depend on configuration.  (In this case, evaluating `config.users.users.sillyb.home` would still require evaluating far enough to find the keys on `config.users.users`.  But `users.extraUsers.rpc` would unconditionally *exist*, just might be `disabled`, so we wouldn't have to dig into `rpcbind` configuration to determine that.)

Unfortunately, I think this would be a pretty invasive change in nixpkgs, and I'm not sure it's even practical, since I'd expect that `disabled` flag would likely break a number of places where existence of a key is assumed to mean something.
