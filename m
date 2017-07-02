From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Sun, 02 Jul 2017 22:05:37 +0000
Message-ID: <25654.rc125193683@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r125193683
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    dir=$out/opt/brother/Printers/MFCL2700DN
> +
> +    substituteInPlace $dir/cupswrapper/brother_lpdwrapper_MFCL2700DN \
> +      --replace /usr/bin/perl ${perl}/bin/perl \
> +      --replace "basedir =~" "basedir = \"$basedir\"; #" \
> +      --replace "PRINTER =~" "PRINTER = \"MFCL2700DN\"; #"
> +
> +    wrapProgram $dir/cupswrapper/brother_lpdwrapper_MFCL2700DN \

`"$dir"`
