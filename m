From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Mon, 14 Dec 2026 23:18:45 +0000
Message-ID: <485982.rc4921756479@nixpkgs.nixlore.dev>
In-Reply-To: <485982.rc4903386452@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.rc4903386452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4921756479
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

XAPPLRESDIR is for runtime. But we [could](https://github.com/ThomasDickey/xterm-snapshots/blob/xterm-412/aclocal.m4#L4018) drop the --with-app-defaults.
