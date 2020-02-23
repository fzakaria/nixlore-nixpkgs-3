From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: allow supplying raw ppd file
Date: Sun, 23 Feb 2020 00:21:37 +0000
Message-ID: <80601.rc382952274@nixpkgs.nixlore.dev>
In-Reply-To: <80601.patch.aa36a1674087@nixpkgs.nixlore.dev>
References: <80601@nixpkgs.nixlore.dev> <80601.patch.aa36a1674087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80601#discussion_r382952274
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -82,13 +86,27 @@ in {
>                '';
>              };
>              model = mkOption {
> -              type = types.str;
> +              type = types.nullOr types.str;

There is a `types.either`
