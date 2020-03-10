From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Tue, 10 Mar 2020 19:34:24 +0000
Message-ID: <82185.rc390562275@nixpkgs.nixlore.dev>
In-Reply-To: <82185.rc389991258@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev> <82185.rc389991258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#discussion_r390562275
X-GitHub-Login: matt-snider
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

Good point, fixed it
