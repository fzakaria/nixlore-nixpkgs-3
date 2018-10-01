From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 19:31:57 +0000
Message-ID: <47610.rc221729076@nixpkgs.nixlore.dev>
In-Reply-To: <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r221729076
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -33,11 +82,18 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  configureFlags = [
> -    "--disable-gtk_legacy"
> -    "--disable-gtk_next"
> -    "--disable-unity"
> -  ];
> +  configureFlags = [ "--enable-parallel" ]
> +    ++ (disableFlag "gnome" enableGnome)

`disableFlag` returns a string, so why the `++`?
