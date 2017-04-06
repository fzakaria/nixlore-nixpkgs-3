From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Thu, 06 Apr 2017 22:54:27 +0000
Message-ID: <24570.c292350512@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-292350512
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the loop (and learned more about mkIf and NixOS modules in the process).  It turns out that rpcbind isn't actually enabled anywhere, but checking if it's enabled causes a loop.

I believe the loop is as follows:

- the configuration.nix given above sets the `fileSystems` config option to depend on `config.users.users.sillyb.home`
- For reasons I don't fully understand, this is depending on all of `config.users.users`.
- rpcbind.nix contains `mkIf config.services.rpcbind.enable { ... users.extraUsers.rpc = ... }`.  So in order to determine if the rpc user is in users.users, we need to determine if config.services.rpcbind.enable is set.
- nixos/modules/tasks/filesystems/nfs.nix contains `mkIf (... config.boot.supportedFilesystems) { ... services.rpcbind.enable = true })`.  So to see if rpcbind.enable is set, we need to know what's in supportedFileSystems.
- But `boot.supportedFilesystems` depends (through a couple function calls in modules/tasks/filesystems.nix) on config.fileSystems; this completes the loop.

It seems like this is exactly the sort of thing mkIf is designed to prevent, but it's failing to do so here.  AFAICT, the only reasonable place to break the chain is config.users.users; we shouldn't need to know about other users in order to get sillyb's home directory.  But I don't see where that dependency is coming from; commenting out chucks of modules/config/user-groups.nix didn't seem to help, so I'm wondering if it's an artifact of how submodule options are computed.

In any case, this is pretty far outside my comfort zone; it'd probably be good to have someone better versed in the configuration implementation take a look.

(And as a workaround, if you can use "/home/sillyb" or similar instead of the computed home directroy, that solves the loop; I don't know if that's practical, but it certainly is the easiest quick fix.)
