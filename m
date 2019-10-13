From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 23:27:28 +0000
Message-ID: <71095.rc334303343@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334301491@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334301491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334303343
X-GitHub-Login: jtojnar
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

Hmm, it enables it based on the [presence of the library](https://github.com/GPGTools/pinentry/blob/b75069d5bd129d58c3976aa73726773317a69fab/configure.ac#L313-L315). Maybe we should also add `--disable-{pinentry,fallback}-curses` to avoid building it when it is not in `enabledFlavors` but is propagated into inputs.
