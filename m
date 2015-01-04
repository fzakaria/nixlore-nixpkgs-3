From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh : promptinit and compinit definition files not found
Date: Sun, 04 Jan 2015 12:55:35 +0000
Message-ID: <5571.c68631912@nixpkgs.nixlore.dev>
In-Reply-To: <5571@nixpkgs.nixlore.dev>
References: <5571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5571#issuecomment-68631912
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, sorry for that, my NixOS box is broken right now, so I couldn’t test the changes thoroughly.

This default value of `$FPATH` gets hardcoded during build of `zsh` (by the way, surprisingly, there is no easy way to get rid of `/usr/local/share/zsh/site-functions`). Of all the default paths only `/nix/store/…-zsh-5.0.7/share/zsh/5.0.7/functions` (which they call `fndir`) is interesting for us, because the other one is already handled by `profileRelativeEnvVars`.

Right now I see two possible solutions (in order of preference):
1. Make `profileRelativeEnvVars` _prepend_ paths. Why does it _overwrite_ the variable, anyway? Is that a feature or a bug? (/cc @oxij @edolstra @nbp).
2. Append this per-zsh-instance path separately during shell initialization.
