From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo.map: fix URL
Date: Thu, 25 Apr 2019 10:11:35 +0000
Message-ID: <60201.rc278484968@nixpkgs.nixlore.dev>
In-Reply-To: <60201.patch.6e100ae88f10@nixpkgs.nixlore.dev>
References: <60201@nixpkgs.nixlore.dev> <60201.patch.6e100ae88f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60201#discussion_r278484968
X-GitHub-Login: teto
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

shouldn't that depend on version too ? or just give the github link
