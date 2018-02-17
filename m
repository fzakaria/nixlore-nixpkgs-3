From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixedsys-excelsior: init at 3.00.
Date: Sat, 17 Feb 2018 11:20:58 +0000
Message-ID: <35001.rc168919326@nixpkgs.nixlore.dev>
In-Reply-To: <35001.patch.91744fc76f5f@nixpkgs.nixlore.dev>
References: <35001@nixpkgs.nixlore.dev> <35001.patch.91744fc76f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35001#discussion_r168919326
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fixedsys-excelsior/default.nix b/pkgs/data/fonts/fixedsys-excelsior/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "fixedsys-excelsior-${version}";
> +
> +  src = fetchurl {
> +    url = http://www.fixedsysexcelsior.com/fonts/FSEX300.ttf;
> +    sha256 = "6ee0f3573bc5e33e93b616ef6282f49bc0e227a31aa753ac76ed2e3f3d02056d";
> +  };
> +
> +  phases = [ "installPhase" ];

You can use `runCommand` for simple cases like this where you don't need the stdenv phases.
