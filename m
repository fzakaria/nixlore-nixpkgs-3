From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override options of modules (documentation wanted)
Date: Fri, 24 Mar 2023 04:23:18 +0000
Message-ID: <16884.c1482229783@nixpkgs.nixlore.dev>
In-Reply-To: <16884@nixpkgs.nixlore.dev>
References: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884#issuecomment-1482229783
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in nixpkgs currently that isn't the case, where we need to use `apply` to work around the lack of perfectly atomic options, we already have mkAfter / mkBefore to work around the limits of strings, especially places like `extraConfig` that seems like a very common pattern.

For example, tho only tangentially related `qemu-vm.nix`, has a bunch of hard coded values, for example it's impossible to omit the memory parameter, and it's also limited to positive integers, meaning you cannot make it dynamic at runtime or provide the secondary parameters, `slots` and `maxmem`, luckily qemu treats the last argument as priority, so we can work around it, but not every app and every possible matrix of configuration settings will happily accept this kind of "append only" work around.

Also, it would be nice if `qemu-vm.nix` didn't use a list for `virtualisation.sharedDirectories`, and hard code two unneeded directories but that's currently the case and from what I gather the only way to remove these directories is to use apply or fork nixpkgs.
