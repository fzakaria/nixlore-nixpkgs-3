From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9332cdw: init at 1.1.3-0/1.1.4-0
Date: Sun, 31 May 2020 14:27:11 +0000
Message-ID: <88914.rc432952570@nixpkgs.nixlore.dev>
In-Reply-To: <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
References: <88914@nixpkgs.nixlore.dev> <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88914#discussion_r432952570
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +  model = "mfc9332cdw";
> +  relpath_printer = "opt/brother/Printers/${model}";
> +in rec {
> +  mfc9332cdwlpr = pkgsi686Linux.stdenv.mkDerivation rec {
> +    version = "1.1.3-0";
> +    name = "${model}drv-${version}";
> +    dlfid = "dlf101620";
> +    relpath_lpd = "${relpath_printer}/lpd";

move these into the above let expr, so it's more readable what other variables are available inside the `mkDerivation`.
