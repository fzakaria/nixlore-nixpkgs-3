From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Tue, 07 Aug 2018 13:28:54 +0000
Message-ID: <33219.c411055879@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-411055879
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, took a second look at this, and I think I've come up with something of a solution, though perhaps a little bit ugly: https://github.com/hedning/nixpkgs/commit/07fe4f3956f53c2d9557353f05b12814b8256f26

We need a shell agnostic, and therefor, exported guard to prevent environment clobbering between different shells. But we can't simply share eg. bash's `__ETC_PROFILE_DONE` guard, since each shell might need some specific setup.

So building on the idea behind `__ETC_PROFILE_DONE` we create `__NIXOS_SET_ENVIRONMENT_DONE` which only guards against sourcing `system.build.setEnvironment`. For instance in `/etc/bashrc` we first check `__NIXOS_SET_ENVIRONMENT_DONE` sourcing the common environment if it's not set.  We then check for `__ETC_PROFILE_DONE` sourcing the shell specific `profile` if that's not done.

I'm not sure if it's actually wanted behavior to source effectively the whole`/etc/profile` from `/etc/bashrc`, I suspect the purpose was to source the basic environment and `shellInit`, not `loginShellInit`, so we should probably break that out.

Login shells will not check `__NIX_SET_ENVIRONMENT_DONE`, but rather source `setEnvironment` unconditionally.

One ZSH specific problem with this approach is that variables set in `shellInit` might be clobbered by new login shells due to `/etc/zprofile` being sourced after `/etc/zshenv`. Not quite sure how to fix that.
