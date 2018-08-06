From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add gnome wayland support
Date: Mon, 06 Aug 2018 21:27:40 +0000
Message-ID: <44497.c410858490@nixpkgs.nixlore.dev>
In-Reply-To: <44497@nixpkgs.nixlore.dev>
References: <44497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44497#issuecomment-410858490
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue I bumped into (dogfooding the PR at the moment):

`gnome-session` launches a login shell using the user's preferred shell (as opposed to `xsessionWrapper` sourcing `/etc/profile`). In my case ZSH.

This results in any new interactive bash shells to source `/etc/profile`. In particular running `nix run nixpkgs.some-package` will result in an  environment with a PATH that doesn't include the package. `nix-shell` is unaffected, so this might be a bug in `nix`, but it's never the less very sub-optimal. We're basically hitting a strange variant of #33219

The problem boils down to [`$__ETC_PROFILE_DONE`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash/bash.nix#L188) never being set.

In lieu of `/etc/environment` we would probably need some sort of shell agnostic variant of `__ETC_PROFILE_DONE` that guards against sourcing the environment again for interactive shells.
