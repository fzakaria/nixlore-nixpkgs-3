From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Thu, 13 Jul 2017 19:36:48 +0000
Message-ID: <25654.rc127311313@nixpkgs.nixlore.dev>
In-Reply-To: <25654.rc125193683@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.rc125193683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r127311313
X-GitHub-Login: 4z3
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

Why quote `$dir` here when `$out` isn't quoted anywhere? Only reason I could imagine is ShellCheck complaining :)
