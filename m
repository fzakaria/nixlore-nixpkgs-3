From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-201106w: init at 1.0.1
Date: Sun, 03 Feb 2019 10:26:54 +0000
Message-ID: <54332.rc253296182@nixpkgs.nixlore.dev>
In-Reply-To: <54332.patch.1bf2d8673975@nixpkgs.nixlore.dev>
References: <54332@nixpkgs.nixlore.dev> <54332.patch.1bf2d8673975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54332#discussion_r253296182
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201106w/default.nix b/pkgs/misc/drivers/epson-201106w/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  filterVersion = "1.0.0";
> +in
> +  stdenv.mkDerivation {
> +
> +    name = "epson-201106w-${version}";
> +
> +    src = fetchurl {
> +      url = "http://a1227.g.akamai.net/f/1227/40484/7d/download.ebz.epson.net/dsc/f/01/00/01/68/59/dee56db137975af6e7bec719f5eabffbf26ff248/epson-inkjet-printer-201106w-${version}-1lsb3.2.src.rpm";

please, use official link `https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-201106w-${version}-1lsb3.2.src.rpm`. I see that another epson driver does get the `.src.rpm` file from official site (https://github.com/NixOS/nixpkgs/blob/16535fc29e42312016a75af1f6d0d0151eeca0bb/pkgs/misc/drivers/epson_201207w/default.nix)

The `akamai.net` is CDN.
