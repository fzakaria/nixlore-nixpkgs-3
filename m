From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve documentation
Date: Wed, 23 Aug 2017 15:13:52 +0000
Message-ID: <28481.rc134781816@nixpkgs.nixlore.dev>
In-Reply-To: <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
References: <28481@nixpkgs.nixlore.dev> <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28481#discussion_r134781816
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -6,90 +6,101 @@ let
>    cfg = config.services.caddy;
>    configFile = pkgs.writeText "Caddyfile" cfg.config;
>  in
> -{
> -  options.services.caddy = {
> -    enable = mkEnableOption "Caddy web server";
> +  {

Thank you for this. We are in nit-picking territory but the indentation is incorrect. It should either be:

```
in
{
  options....
```
or
```
in {
  options...
```
That basically throws off the indentation for the rest of the PR.
