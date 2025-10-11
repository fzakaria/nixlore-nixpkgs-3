From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinyproxy: fix config generation handling of strings
Date: Sat, 11 Oct 2025 20:48:33 +0000
Message-ID: <411151.rc2423127063@nixpkgs.nixlore.dev>
In-Reply-To: <411151.patch.51e905a84e99@nixpkgs.nixlore.dev>
References: <411151@nixpkgs.nixlore.dev> <411151.patch.51e905a84e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411151#discussion_r2423127063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251011204833.hp2gCvrNJUJqxpzoiFdXxlO9GZJVCzGW7e8Lu9o7R50@z>

> diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
> @@ -45,16 +40,16 @@ in
>        enable = mkEnableOption "Tinyproxy daemon";
>        package = mkPackageOption pkgs "tinyproxy" { };
>        settings = mkOption {
> -        description = "Configuration for [tinyproxy](https://tinyproxy.github.io/).";
> +        description = "Configuration for [tinyproxy](https://tinyproxy.github.io/). Note that whether a string-like value needs to double-quoted varies for each configuration option, and, unless specified explicitly here needs to be manually wrapped.";

```suggestion
        description = ''
          Configuration for [tinyproxy](https://tinyproxy.github.io/).

          Note that whether a string-like value needs to double-quoted varies for each configuration option, and, unless specified explicitly here needs to be manually wrapped.
        '';
```
