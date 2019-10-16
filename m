From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 16:47:04 +0000
Message-ID: <71095.rc335589594@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334301210@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334301210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r335589594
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

After thinking about it a bit, I'd like to keep the current behaviour, and not introduce any defaults or "always outputs". If somebody wishes to change the pinentry to be used, they can set `enabledFlavors`, or just pick one of the outputs already provided in top-level for convenience.
