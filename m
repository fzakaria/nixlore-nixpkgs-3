From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 08 May 2023 13:18:04 +0000
Message-ID: <9415.c1538348394@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1538348394
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue so far has been my biggest hell with using Nix outside of NixOS and it is quite important for a few projects. There are two solutions I think could work, but maybe I am missing something:

1) Why put the OpenGL implementation in `/var/run/...` instead of the usual `/usr/lib/...`? NixOS seems to already populate things like `/bin/bash`, `/etc`, it could also create a symlink in `/usr/lib/libGL.so` to the actual `libGL` used in the store?

2) Alternatively, maybe programs could link to a special `libGL` wrapper in the store. This wrapper would then forward the loading to either `/var/run/..`, `/usr/lib/...` and others places where it could look for a `libGL` implementation, as detected at runtime.

But maybe I am missing something? I can imagine there may be still issues with mixing the `libc` linked from the `libGL` of the foreign system and the one from the nix-store, but those issues are no less than what we already have with `nixGL`.

But at least this would make `nixGL` obsolete, making using `nix-shell` in foreign systems so much easier, and so would also be so much easier to bundle applications as `appimage` and the other mechanisms supported by the new `nix bundle` command. I would love for this to be resolved, as `nix-shell`, `nix-bundle` etc are all such incredibly amazing tools, but the usability is so limited if reduced to non-graphical applications...

Any ideas?
