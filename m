From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Fri, 17 Apr 2020 13:21:21 +0000
Message-ID: <83769.rc410217475@nixpkgs.nixlore.dev>
In-Reply-To: <83769.rc410188690@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev> <83769.rc410188690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#discussion_r410217475
X-GitHub-Login: 1000101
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

Sounds about right, let's do it that way.
