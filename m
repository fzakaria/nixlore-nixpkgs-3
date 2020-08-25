From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Tue, 25 Aug 2020 09:33:29 +0000
Message-ID: <59959.c679916958@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-679916958
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we're stuck until nix gets proper secrets/passwords support.

Exactly

> Adding some machinery somewhere to check for an existing file (e.g. at runtime or at nixos-rebuild time)

If we were to do that, then runtime, obviously. Such a hand-maintained file is mutable state, hence has no bearing on the build.

> If your config is correct, the resulting build of the OS also should be

I'm not talking about making this an error, mind you. I'd just prefer being able to find the source of this error in the logs, without having to debug the whole networking stack.

I think, just dropping a warning when `wpa_supplicant` starts with a generated config, while `/etc/wpa_supplicant.conf` is also present, could potentially benefit many users.
