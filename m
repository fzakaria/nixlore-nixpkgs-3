From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure problem was really a user nixos setup problem!
Date: Wed, 18 Mar 2015 21:21:45 +0000
Message-ID: <6879.c83184241@nixpkgs.nixlore.dev>
In-Reply-To: <6879@nixpkgs.nixlore.dev>
References: <6879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6879#issuecomment-83184241
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh I didn't see the zsh. @ardumont, simply source `.nix-profile/etc/profile.d/nix.sh` from `~/.zshenv`. `zshrc` is only used for interactive shells, and as such is not sourced before running remote commands through ssh non-interactively (as nix-copy-closure does).
