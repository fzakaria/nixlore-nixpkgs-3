From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not apply UID/GID change when mutableUsers = false
Date: Tue, 07 May 2019 03:13:20 +0000
Message-ID: <12170.c489891094@nixpkgs.nixlore.dev>
In-Reply-To: <12170@nixpkgs.nixlore.dev>
References: <12170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12170#issuecomment-489891094
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @domenkozar Can you advise on what a user should do to properly handle this situation?

Besides the obvious ``chown`` required in ``/home``, ``/nix/var/nix/profiles/per-user`` also needs fixing up. Are there other places?
Handy command: ``for d in *; do chown -R $d $d; done``
It's still too easy to hose your system (https://github.com/NixOS/nixpkgs/issues/60732) so let's document how to recover from this.
