From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "i3: add `configFile` to enable cutom configuration locations"
Date: Mon, 03 Jul 2017 16:28:44 +0000
Message-ID: <27046.c312688578@nixpkgs.nixlore.dev>
In-Reply-To: <27046@nixpkgs.nixlore.dev>
References: <27046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27046#issuecomment-312688578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Users can configure i3 by making a wrapper script which passes `-c`.

well, I did something similar in my change, so we support such a behavior natively ATM :-)

> Most notable ones embed their config at compile time, making it mandatory

this is exactly what I and @bennofs wanted to avoid

> One notable huge advantage to something like [...] is a nixos-rebuild switch can take effect without restarting display-manager, just via `$mod+Shift+p`.

could you elaborate? I'm not 100% sure what you mean with this (AFAIK the `windowManager` session requires a restart when changes were applied, e.g. by a `nixos-rebuild`, right?)
