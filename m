From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:46:22 +0000
Message-ID: <71095.rc334301210@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334301210
X-GitHub-Login: matthewbauer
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

I think it might make sense to just put pinentry-tty and pinentry-emacs in the default output. Perhaps pinentry-curses as well. They are all pretty small and don't increase closures sizes significantly.
