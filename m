From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Thu, 12 Mar 2020 19:57:30 +0000
Message-ID: <82429.rc391857929@nixpkgs.nixlore.dev>
In-Reply-To: <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev> <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#discussion_r391857929
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -164,15 +168,24 @@ in {
> [...]
>          description = ''
>            How to identify the server on the network.
>          '';
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        example = literalExample "pkgs.mediatomb";

Given the wide range of options available it might be more valuable to show an example with an `override`.
