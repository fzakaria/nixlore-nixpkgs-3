From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Tue, 09 May 2017 19:24:47 +0000
Message-ID: <25654.rc115579956@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r115579956
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    wrapProgram $dir/cupswrapper/brother_lpdwrapper_MFCL2700DN \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils gnugrep gnused ]}
> +
> +    mkdir -p $out/lib/cups/filter
> +    mkdir -p $out/share/cups/model
> +
> +    ln $dir/cupswrapper/brother_lpdwrapper_MFCL2700DN $out/lib/cups/filter
> +    ln $dir/cupswrapper/brother-MFCL2700DN-cups-en.ppd $out/share/cups/model

I am not quite sure, if nix handles hard-links properly. Does a symlink `-s` also works here?
