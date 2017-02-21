From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crack-attack: enable sound support in the crack-attack game.
Date: Tue, 21 Feb 2017 14:56:44 +0000
Message-ID: <22905.c281367319@nixpkgs.nixlore.dev>
In-Reply-To: <22905@nixpkgs.nixlore.dev>
References: <22905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22905#issuecomment-281367319
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsmaniac if you're using `nix-daemon`, you can't control sandboxing that way (in a multi-user environment, some of the point of sandboxing would be lost if users could control it). Sandboxing is configured in `nix.conf` via `nix.useSandbox` or `nix.useChroot` if you're on an older NixOS.

One thing you could try something like `NIX_CFLAGS_COMPILE = "-I${SDL.dev}/include"` (or wherever the supposedly missing file resides); it's kind of ugly, but at least then you can ensure it'll be in the include path. Then again, adding `SDL` to inputs ought to be sufficient, if the headers are in a standard location ...
