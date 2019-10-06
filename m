From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reliable epson
Date: Sun, 06 Oct 2019 15:51:52 +0000
Message-ID: <70491.rc331796468@nixpkgs.nixlore.dev>
In-Reply-To: <70491.patch.959930f7fd58@nixpkgs.nixlore.dev>
References: <70491@nixpkgs.nixlore.dev> <70491.patch.959930f7fd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70491#discussion_r331796468
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
> @@ -30,7 +30,15 @@ let plugins = {
> [...]
>      src = fetchurl {
> -      url = "https://download2.ebz.epson.net/iscan/plugin/perfection-v330/rpm/x64/iscan-perfection-v330-bundle-${version}.x64.rpm.tar.gz";
> +      # To find new versions, visit
> +      # http://download.ebz.epson.net/dsc/search/01/search/?OSC=LX and search for
> +      # some printer like for instance "WF-7210" to get to the most recent
> +      # version.  
> +      # NOTE: Don't forget to update the webarchive link too!
> +      url = [

It seems `url` should be plural.
