From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 16:45:28 +0000
Message-ID: <71095.rc335588760@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334301491@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334301491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r335588760
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,60 +1,96 @@
> [...]
> +      inputsSatisfied = all (f: ! isNull f) inputs;
> +    in
> +      assert inputsSatisfied;
> +      optionalString (flag != null)
> +        (mkEnable (elem f enabledFlavors && inputsSatisfied) ("pinentry-" + flag));
> +
> +  flavorInfo = {
> +    curses = { bin = "curses"; buildInputs = [ ncurses ]; };

I added `flag = "curses"` here, so we'll automatically configure a `--disable-pinentry-curses` if it's not in `enabledFlavors`.
