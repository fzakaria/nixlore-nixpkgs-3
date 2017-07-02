From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Sun, 02 Jul 2017 22:06:46 +0000
Message-ID: <25654.rc125193697@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.ba096d8ddf26@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.ba096d8ddf26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r125193697
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix b/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    dir=$out/opt/brother/Printers/MFCL2700DN
> +
> +    substituteInPlace $dir/lpd/filter_MFCL2700DN \
> +      --replace /usr/bin/perl ${perl}/bin/perl \
> +      --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$dir\"; #" \
> +      --replace "PRINTER =~" "PRINTER = \"MFCL2700DN\"; #"
> +
> +    wrapProgram $dir/lpd/filter_MFCL2700DN \

Same
