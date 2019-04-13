From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Sat, 13 Apr 2019 21:24:52 +0000
Message-ID: <58960.c482890017@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#issuecomment-482890017
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You really should not override `configurePhase` it breaks things like `configureFlags`. You can call `automake` in `preConfigure`.

Or you can override the flags `autoreconfHook` sets with `autoreconfFlags`:

https://github.com/NixOS/nixpkgs/blob/05a53ecd827c5910e34171e7681c56913b29add1/pkgs/build-support/setup-hooks/autoreconf.sh#L5
