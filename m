From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: fix malformed meta.maintainers
Date: Sun, 18 Aug 2019 21:20:45 +0000
Message-ID: <66842.rc315002871@nixpkgs.nixlore.dev>
In-Reply-To: <66842.rc315002772@nixpkgs.nixlore.dev>
References: <66842@nixpkgs.nixlore.dev> <66842.rc315002772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66842#discussion_r315002871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -44,6 +44,6 @@ buildPythonPackage rec {
>      description = "Python library for communicating with TREZOR Bitcoin Hardware Wallet";
>      homepage = "https://github.com/trezor/trezor-firmware/tree/master/python";
>      license = lib.licenses.gpl3;
> -    maintainers = with lib.maintainers; [ np prusnak mmahut "1000101" ];
> +    maintainers = with lib.maintainers; [ np prusnak mmahut ] ++ [ lib.maintainers."1000101" ];
>    };

Also you can use `lib.maintainers.foo`  inside the first list – `with` statement just extends scope with unbound names.
