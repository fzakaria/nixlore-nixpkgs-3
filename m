From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 12:04:10 +0000
Message-ID: <34416.rc173620406@nixpkgs.nixlore.dev>
In-Reply-To: <34416.patch.c40e0af60cfb@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.patch.c40e0af60cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r173620406
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    vala intltool pkgconfig
> +  ];
> +
> +  configureFlags = [ "--disable-static" ];
> +
> +  buildInputs = [ libkkc ibus skk-dicts gnome3.gtk3 ];

Don't use `gnome3` as an argument; instead just use `gtk3`.
