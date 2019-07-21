From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fxlinuxprint: init at 1.1.2-1
Date: Sun, 21 Jul 2019 06:44:48 +0000
Message-ID: <65196.rc305603467@nixpkgs.nixlore.dev>
In-Reply-To: <65196.rc305599528@nixpkgs.nixlore.dev>
References: <65196@nixpkgs.nixlore.dev> <65196.rc305599528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65196#discussion_r305603467
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fxlinuxprint/default.nix b/pkgs/misc/cups/drivers/fxlinuxprint/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    mkdir -p $out
> +    dpkg -x $src/fxlinuxprint_${version}_${debPlatform}.deb $out
> +
> +    mv $out/usr/* $out
> +    rmdir $out/usr
> +
> +    mkdir -p $out/share/cups/model
> +    mv $out/share/ppd/FujiXerox/* $out/share/cups/model

done something equivalent in 58453ef967ed9d6f6a32101d4177fd0675f2523c
