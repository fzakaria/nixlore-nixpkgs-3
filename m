From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Fri, 17 Apr 2020 12:27:43 +0000
Message-ID: <83769.rc410188690@nixpkgs.nixlore.dev>
In-Reply-To: <83769.patch.2d86cca35edb@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev> <83769.patch.2d86cca35edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#discussion_r410188690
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

I know I have introduced this option, but on a second thought, it is quite unnecessary to force these settings upon user. Wouldn't it be reasonable to drop it - along with forceSSL?

But in that case, I guess: `fastcgi_param HTTPS on;` would have to go, too.

I'm open to discussion on this one :).
