From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 11 May 2019 07:46:53 +0000
Message-ID: <60788.rc283086455@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc283051556@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc283051556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r283086455
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,339 @@
> [...]
> +  };
> +
> +in {
> +
> +  options = {
> +    services.mastodon = {
> +      enable = lib.mkEnableOption "Mastodon federated social network";
> +      configureNginx = lib.mkEnableOption ''

The problem with `mkEnableOption` is it tries to synthesize a description from a name, but when you're providing a full description, that doesn't particularly work. I'm suggesting

```nix
configureNginx = lib.mkOption {
  default = false;
  example = true;
  description = ''
    Configure nginx as reverse proxy for mastodon
    Alternatively you can configure a reverse-proxy of your choice to serve these paths:
    …
    https://github.com/tootsuite/mastodon/blob/master/dist/nginx.conf
  '';
  type = lib.types.bool;
};
```
