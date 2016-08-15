From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a guard to prevent `NIXPKGS_CONFIG` from leaking into `nixos-rebuild`/hydra farm builds
Date: Mon, 15 Aug 2016 16:15:45 +0000
Message-ID: <15230.c239848330@nixpkgs.nixlore.dev>
In-Reply-To: <15230@nixpkgs.nixlore.dev>
References: <15230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15230#issuecomment-239848330
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox, I don't see an easy way to do this without putting an ugly hack in hydra. Also I think the more important underlying issue would be to clean up the hodge-podge of default hardcoded paths (e.g.: `$HOME/.nixpkgs/config.nix`), environment variables (e.g.: `NIXOS_CONFIG`), members of `NIX_PATH` (e.g.: `nixos-config`) that are currently in use.

I don't see a way to do this without breaking backward compatibility and I don't think I could come up with a natural enough proposal that it would be merged so I'll just put up with the status quo and close this issue for now.
