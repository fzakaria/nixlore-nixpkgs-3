From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 13:46:42 +0000
Message-ID: <12474.c172858489@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172858489
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using this for my minimal Nix-based containers — I'd like to prevent accidentally pulling in coreutils.

Well, as I said, build products should not depend on `/usr/bin/env` due to `patchShebangs`. If they do, then that's a bug that should be fixed.

>  I've found that the build chroot still occasionally ends up requiring `/usr/bin/env`, and the same applies.

Chrooted builds have no `/usr/bin/env`. Packages that rely on that path at built time will fail (https://github.com/NixOS/nixpkgs/issues/6227).
