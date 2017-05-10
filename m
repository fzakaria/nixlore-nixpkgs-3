From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Wed, 10 May 2017 09:06:31 +0000
Message-ID: <25654.rc115689632@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r115689632
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    basedir=${mfcl2700dnlpr}/opt/brother/Printers/MFCL2700DN
> +    dir=$out/opt/brother/Printers/MFCL2700DN
> +
> +    substituteInPlace $dir/cupswrapper/brother_lpdwrapper_MFCL2700DN \
> +      --replace /usr/bin/perl ${perl}/bin/perl \
> +      --replace "basedir =~" "basedir = \"$basedir\"; #" \
> +      --replace "PRINTER =~" "PRINTER = \"MFCL2700DN\"; #"

There is a symlink racecondition vulnerability in this wrapper code. I will make a pull request to harden cups against these kind of attacks.
