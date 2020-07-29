From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System git version suffix is not computed correctly when nixpkgs is a git worktree
Date: Wed, 29 Jul 2020 02:09:55 +0000
Message-ID: <48539.c665388815@nixpkgs.nixlore.dev>
In-Reply-To: <48539@nixpkgs.nixlore.dev>
References: <48539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48539#issuecomment-665388815
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been annoyed by this for a while as well, and finally took some time to look into it, which eventually led me here.

There is another piece of the puzzle that took me a while to discover: at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-rebuild.sh#L392, the `.version-suffix` file is only written if `$canRun`; that in turn is only true for `nixos-rebuild boot`, `nixos-rebuild switch`, or `nixos-rebuild test` (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-rebuild.sh#L213).

My workflow leads me to almost always run `switch` or `boot` from a non-worktree, but frequently run `build` from a worktree.  So I was confused for a while into thinking that the problem was related to worktrees, when now AFAICT it's not.

If we really believe the reasoning in the commit message of f0f040c, then I think we should remove the commit hash from the system name entirely.  This way, one can `nixos-rebuild build` and then later on be sure that a `nixos-rebuild switch` from that same commit will not need to rebuild anything.
