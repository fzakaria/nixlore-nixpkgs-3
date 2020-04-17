From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Fri, 17 Apr 2020 13:19:31 +0000
Message-ID: <83769.rc410216392@nixpkgs.nixlore.dev>
In-Reply-To: <83769.rc410188690@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev> <83769.rc410188690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#discussion_r410216392
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -18,244 +19,350 @@ let
> [...]
> +      nginx = mkOption {
> +        type = types.submodule (
> +          recursiveUpdate
> +            (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
> +            {
> +              # Enable encryption by default,
> +              options.forceSSL.default = true;
> +              options.enableACME.default = true;

I guess it would be wise to go with the default that works in most cases. ACME does not always work depending on restrictive DNS CA records or missing internet connection.

The [default](https://nixos.org/nixos/options.html#forcessl) seems to be to disable ACME and not to force SSL. But it should be enabled in the example.

Regarding [ninx fastcgi](https://nginx.org/en/docs/http/ngx_http_fastcgi_module.html), if_not_empty should do the trick.

>  If the directive is specified with if_not_empty (1.1.11) then such a parameter will be passed to the server only if its value is not empty:
>
>    fastcgi_param HTTPS           $https if_not_empty;
