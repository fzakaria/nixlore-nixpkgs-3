From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9332cdw: init at 1.1.3-0/1.1.4-0
Date: Sun, 31 May 2020 14:28:24 +0000
Message-ID: <88914.rc432952669@nixpkgs.nixlore.dev>
In-Reply-To: <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
References: <88914@nixpkgs.nixlore.dev> <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88914#discussion_r432952669
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    src = fetchurl {
> +      url = "https://download.brother.com/welcome/${dlfid}/${model}lpr-${version}.i386.deb";
> +      sha256 = "8ab136ef6a99f7abb6ee31f75218c29ba02a45a9dbc2ae3014bd11be2e67b856";
> +    };
> +
> +    nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +    unpackPhase = "dpkg-deb -x $src $out";

use `unpackCmd` instead of overriding the whole phase.
