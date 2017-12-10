From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container terminate doesn't terminate systemd in container, container hangs
Date: Sun, 10 Dec 2017 23:43:50 +0000
Message-ID: <32551.c350591766@nixpkgs.nixlore.dev>
In-Reply-To: <32551@nixpkgs.nixlore.dev>
References: <32551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32551#issuecomment-350591766
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I've got the reason. In

https://github.com/NixOS/nixpkgs/blob/4d0875a56ef012fbd26095feda89438ea812e01a/pkgs/tools/virtualization/nixos-container/nixos-container.pl#L265-L276

it calls `terminateContainer` (which does `machinectl terminate`, which runs asynchronously and immediately returns), and then we immediately delete the `$profileDir`, `$gcRootsDir`, `$root` and the `$confFile`.

Probably `poweroff.target` lives in `$root`, so we delete it here before systemd actually gets the chance to come by there.

This is supported by the observation that when I put a `sleep(5);` after the `terminateContainer` line, everything works fine.

So I think the solution is the same as the solution to #32545 should be: Make `terminateContainer` block until the container is actually gone. Only after that delete the container's root. For an example of how to poll for the container being down, see [here](https://github.com/NixOS/nixops/pull/810/files).

Now we just have to bring that to perl 😱
