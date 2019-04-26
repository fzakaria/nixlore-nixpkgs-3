From: "samsonan-it" <samsonan-it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo.map: fix URL
Date: Fri, 26 Apr 2019 09:43:56 +0000
Message-ID: <60201.rc278879291@nixpkgs.nixlore.dev>
In-Reply-To: <60201.rc278484968@nixpkgs.nixlore.dev>
References: <60201@nixpkgs.nixlore.dev> <60201.rc278484968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60201#discussion_r278879291
X-GitHub-Login: samsonan-it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/keymaps.nix b/pkgs/os-specific/linux/kbd/keymaps.nix
> @@ -24,7 +24,8 @@
>  
>      src = fetchurl {
>        name = "neo.map";
> -      url = "https://svn.neo-layout.org/linux/console/neo.map?r=${version}";
> +      url = "https://raw.githubusercontent.com/neo-layout/neo-layout/"
> +          + "a0dee06fed824abfad658b7f10e6d907b270be0a/linux/console/neo.map";

It depends on specific github commit which corresponds to the version 2476 migrated from svn. This url points to the raw version of github file https://github.com/neo-layout/neo-layout/blob/a0dee06fed824abfad658b7f10e6d907b270be0a/linux/console/neo.map .
