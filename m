From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Mon, 24 Aug 2020 10:08:31 +0000
Message-ID: <59959.c679036859@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-679036859
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idiomatic nix solution would be to include the information in `networking.supplicant.<name>.extraConf`. However, if one wants to avoid having your wifi passwords end up in `/nix/store` (which I'm assuming is what you want), using `extraConf` is not an option. So we're stuck until nix gets proper secrets/passwords support.

Adding some machinery somewhere to check for an existing file (e.g. at runtime or at `nixos-rebuild` time) is probably feasible but I'm not sure if it fits the way things are usually done in nix. (If your config is correct, the resulting build of the OS also should be, independent of any pre-existing files I'd say. But I might be wrong about this line of reasoning) I'm not very well acquainted with nix so I'm not sure what the right way forward is currently for your problem @bendlas.
