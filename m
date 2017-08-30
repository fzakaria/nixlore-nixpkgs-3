From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/piwik: Adjust to recent NixOS changes, use nginx's virtualHost instead of replicating
Date: Wed, 30 Aug 2017 19:29:49 +0000
Message-ID: <28749.rc136167069@nixpkgs.nixlore.dev>
In-Reply-To: <28749.patch.ae9d311565d8@nixpkgs.nixlore.dev>
References: <28749@nixpkgs.nixlore.dev> <28749.patch.ae9d311565d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28749#discussion_r136167069
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piwik.nix b/nixos/modules/services/web-apps/piwik.nix
> @@ -170,11 +167,15 @@ in {
> [...]
> -        forceSSL   = cfg.nginx.forceSSL;
> +      "${user}.${config.networking.hostName}" = mkMerge [ cfg.nginx {
> +        # don't allow to override root, as it will almost certainly break piwik
> +        root = mkForce "${pkgs.piwik}/share";
> +
> +        # allow to override SSL settings if necessary, i.e. when using another method than ACME
> +        # but enable them by default, as sensitive login and piwik data should not be transmitted in clear text.
> +        addSSL = mkDefault true;

Strangely, the `mkDefault` options here don't behave like needed: When the user specifies `services.piwik.ngnix = {};`, this results in `adSSL` being *false*, i.e. the default value specified in the original submodule definition at `web-servers/nginx/vhost-options.nix`. ☹️ On the contrary, `root = mkForce…` results in the piwik definition.

I don't understand why this happens. Shouldn't a `mkOption = { default = false; … };` be equivalent to a `mkDefaultOption`, and therefore be overwritten by a `mkDefault`?
@fpletz do you have an idea what's going wrong there?
