From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anura: init at 20171110
Date: Wed, 15 Nov 2017 18:47:54 +0000
Message-ID: <31511.c344689886@nixpkgs.nixlore.dev>
In-Reply-To: <31511@nixpkgs.nixlore.dev>
References: <31511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31511#issuecomment-344689886
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DDR0 

> Could a simple soft link, like ln -s /somewhere/else modules, suffice? You wouldn't need to do any other linking, and nothing in the Anura package would need to change when a module is updated – as long as the module doesn't need a newer version of the engine. (As @teto said, a module is a just folder in the modules folder in Anura.)

Nix store is read-only, so that is not possible. We can't make any changes to `modules/` after Anura has been built. The are really only two viable solutions to the problem on our side besides patching Anura source code: either deeply symlinking (or copying) the engine and game module into a temporary directory on each run, or running Anura in a Linux user namespace chroot, overlaying game data on top of engine via UnionFS. Both take some time on startup and would require a substantial amount of time and work.

On the other hand, if `modules/` was not hard-coded and there was a `--modules-directory` switch to specify a custom modules directory, that would solve this issue. Or, better yet, `--module-path` flag, so that one could play Argentum Age just by fetching game data from GitHub and running `anura --module-path ~/Downloads/citadel`.

> I think Anura has some sort of auto-updater for the engine as well as the game files, but I don't know how it would work for NixOS. Or even if you'd want it to work.

As long as Anura is backwards compatible, that should not be an issue: if the game stops working, the Nix package can be updated or an older version of game data can be used. The auto-updater won't work of course, neither would we want it to.
