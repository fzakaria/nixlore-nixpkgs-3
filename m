From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Sat, 31 Aug 2024 10:03:34 +0000
Message-ID: <14671.c2322849073@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-2322849073
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ntninja Thank you, it's working. so I'm using yours overlay package build derivation. so if there is an update in caddy, what do i have to do? or i have to wait for this derivation be merge with nixpkg git?

1. Open `/etc/nixos/overlay/caddy-custom/default.nix` and change the version number and make the value of `hash` inside `dist` and `src` empty
2. Next set the `vendorHash` value inside the `services.caddy` configuration also to empty
3. Run `nixos-rebuild switch --fast` (it should print “warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='” exactly three times!)
4. The switch will fail but should print you the correct value for the `hash` field inside `src` as ”actual” value – copy that value
5. Edit `/etc/nixos/overlay/caddy-custom/default.nix` again and change the `hash` value inside `src` to the copied value
6. Run `nixos-rebuild switch --fast` again and repeat steps 3 and 4 for the `hash` value inside `dist`
7. Run `nixos-rebuild switch --fast` again and use the “actual” value as `vendorHash` inside `services.caddy`
8. Run `nixos-rebuild switch --fast` one last time and hopefully this time it should work

@crabdancing It’s probably that some module you’re using isn’t compatible with the older version of Caddy that was used in my guide, try repeating after doing the steps above for Caddy 2.8.4!
(Also your profile text speaks to me. :wolf:)
