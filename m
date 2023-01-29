From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Sun, 29 Jan 2023 21:46:57 +0000
Message-ID: <68489.c1407778166@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1407778166
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mimame 

[`services.localtime.enable = true;` is equivalent to `services.localtimed.enable = true;`](https://github.com/NixOS/nixpkgs/blob/ce20e9ebe1903ea2ba1ab006ec63093020c761cb/nixos/modules/services/system/localtimed.nix#L8). (Presumably `services.localtime` is about to be deprecated for `services.localtimed`, so I've changed that; thanks!)

Based on the documentation it looks like [localtimed and automatic-timezoned should be mutually exclusive](https://search.nixos.org/options?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=services.localtimed.enable++services.automatic-timezoned.enable), because both of them say they "[keep] the system timezone up-to-date based on the current location".

Both of them set up geoclue2, so I don't understand why `location.provider = "geoclue2";` should be necessary. Also, localtimed and automatic-timezoned are setting up GeoClue2 in rather different ways, which should maybe be consolidated.

As a side note, [all `location.provider = "geoclue2";` does is set `services.geoclue2.enable = true;`](https://github.com/NixOS/nixpkgs/blob/ce20e9ebe1903ea2ba1ab006ec63093020c761cb/nixos/modules/config/locale.nix#L78), so I don't know why `location.provider` exists.
