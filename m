From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Mon, 09 Mar 2020 22:13:58 +0000
Message-ID: <82185.rc389991258@nixpkgs.nixlore.dev>
In-Reply-To: <82185.patch.acba458b7ed7@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev> <82185.patch.acba458b7ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#discussion_r389991258
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ankisyncd.nix b/nixos/modules/services/misc/ankisyncd.nix
> @@ -0,0 +1,116 @@
> [...]
> +    options.services.ankisyncd = {
> +      enable = mkEnableOption "ankisyncd";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.ankisyncd;
> +        defaultText = literalExample "pkgs.ankisyncd";
> +        example = literalExample "pkgs.ankisyncd";

Nit: having both `defaultText` and `example` being the same value doesn't bring much, so this line could probably be deleted.
