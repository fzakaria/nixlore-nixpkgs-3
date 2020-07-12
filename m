From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial stab at making X11 a configurable dependency of intel-media-drivers
Date: Sun, 12 Jul 2020 13:02:14 +0000
Message-ID: <73277.rc453313923@nixpkgs.nixlore.dev>
In-Reply-To: <73277.patch.0e061a859577@nixpkgs.nixlore.dev>
References: <73277@nixpkgs.nixlore.dev> <73277.patch.0e061a859577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73277#discussion_r453313923
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-driver/default.nix b/pkgs/development/libraries/intel-media-driver/default.nix
> @@ -32,4 +35,9 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ jfrankenau ];
>    };
> +
> +  postFixup = stdenv.lib.optional enableX11 ''

```suggestion
  postFixup = stdenv.lib.optionalString enableX11 ''
```

Because `optional` is for lists.
