From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Sun, 25 Nov 2018 17:13:07 +0000
Message-ID: <50979.rc236081945@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc236078067@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc236078067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236081945
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -18,73 +18,14 @@ in {
>        '';
>      };
>  
> -    latitude = mkOption {
> -      type = types.nullOr types.str;
> -      default = null;
> +    config = mkOption {
> +      type = types.attrs;

If I'm not gravely mistaken merging works fine for attrs, but the INI format used by redshift does have a specific structure that should be reflected in the type, so I'll adopt this.
