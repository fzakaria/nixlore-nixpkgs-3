From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epson-workforce-635-nx625-series: init at 1.0.1
Date: Sun, 21 Oct 2018 22:03:57 +0000
Message-ID: <48752.rc226880173@nixpkgs.nixlore.dev>
In-Reply-To: <48752.patch.e0809da91bae@nixpkgs.nixlore.dev>
References: <48752@nixpkgs.nixlore.dev> <48752.patch.e0809da91bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48752#discussion_r226880173
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix b/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    filter = "epson-inkjet-printer-filter-1.0.0";
> +    driver = "epson-inkjet-printer-workforce-635-nx625-series-1.0.1";
> +  };
> +in stdenv.mkDerivation rec {
> +  name = "epson-inkjet-printer-workforce-635-nx625-series";
> +  version = "1.0.1";
> +
> +  src = builtins.fetchurl {

Use `fetchurl` instead of `builtins.fetchurl` to avoid the evaluation warning.
