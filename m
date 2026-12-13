From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Sun, 13 Dec 2026 09:40:43 +0000
Message-ID: <485982.rc4903386452@nixpkgs.nixlore.dev>
In-Reply-To: <485982.patch.190fb3fd8177@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.patch.190fb3fd8177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4903386452
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213094043.Ou_plG0KH62AsurvDj_HYq4cNlJWIRMC6slm7TB7RWU@z>

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -94,6 +110,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +        --replace-fail "locale >/dev/null" "${lib.getExe' glibc "locale"} >/dev/null"
> +      ''}
> +    done
> +
>      for bin in $out/bin/*; do
>        wrapProgram $bin --set XAPPLRESDIR $out/lib/X11/app-defaults/
>      done

on this though: is it really needed? the devs say that `--with-app-defaults` (set on line 88 in my version of the file) [is enough](https://salsa.debian.org/xorg-team/app/xterm/-/blob/debian-unstable/INSTALL?ref_type=heads#L613-L639). and Guix [doesn't set XAPPLERSDIR](https://codeberg.org/guix/guix/src/commit/3117a4449d978d95e3250035bb8ce7126639f207/gnu/packages/xorg.scm#L5600) either

and that flag also defaults to `PREFIX/lib/X11/app-defaults` and thus, given the prefix is `$out`, is redundant on its own

or am i mistaken and `--with-app-defaults` only configures the path at install time and not at runtime?
