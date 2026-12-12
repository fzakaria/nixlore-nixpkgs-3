From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Sat, 12 Dec 2026 02:19:47 +0000
Message-ID: <485982.rc4896262787@nixpkgs.nixlore.dev>
In-Reply-To: <485982.patch.6801d1fec021@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.patch.6801d1fec021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4896262787
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212021947.6O6AeE_wwQkE_SxVl95RC6gG6oY61y5gaD9x6W9hcI0@z>

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -95,7 +101,18 @@ stdenv.mkDerivation rec {
> [...]
> +      wrapProgramArgs=(--set XAPPLRESDIR $out/lib/X11/app-defaults/)
> +      if [[ $bin =~ (u|koi8r)xterm ]]; then
> +        wrapProgramArgs+=(--prefix PATH : $out/bin:${
> +          lib.makeBinPath [
> +            gnused
> +            gawk
> +            glibc
> +            bashNonInteractive

another missing command is `xmessage`
