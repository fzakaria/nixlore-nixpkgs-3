From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 23:02:18 +0000
Message-ID: <71095.rc334302054@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334301210@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334301210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334302054
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,60 +1,96 @@
> [...]
> +    in
> +      assert inputsSatisfied;
> +      optionalString (flag != null)
> +        (mkEnable (elem f enabledFlavors && inputsSatisfied) ("pinentry-" + flag));
> +
> +  flavorInfo = {
> +    curses = { bin = "curses"; buildInputs = [ ncurses ]; };
> +    tty = { bin = "tty"; flag = "tty"; };

Currently, the first enabled flavor will land in `$out/bin/pinentry`.

We could introduce a `alwaysOut` boolean attribute in `flavorInfo`, which will add a symlink from `$flavour/bin/pinentry-$flavor` to `$flavor/bin/pinentry-$flavor`, but I'm not sure if it's worth the effort - does this guarantee the right pinentry is picked?
