From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/piwik: Adjust to recent NixOS changes, use nginx's virtualHost instead of replicating
Date: Wed, 30 Aug 2017 20:37:27 +0000
Message-ID: <28749.rc136182321@nixpkgs.nixlore.dev>
In-Reply-To: <28749.patch.ae9d311565d8@nixpkgs.nixlore.dev>
References: <28749@nixpkgs.nixlore.dev> <28749.patch.ae9d311565d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28749#discussion_r136182321
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piwik.nix b/nixos/modules/services/web-apps/piwik.nix
> @@ -170,11 +167,14 @@ in {
> [...]
> -        forceSSL   = cfg.nginx.forceSSL;
> +      "${user}.${config.networking.hostName}" = mkMerge [ cfg.nginx {
> +        # don't allow to override root, as it will almost certainly break piwik
> +        root = mkForce "${pkgs.piwik}/share";
> +
> +        # allow to override SSL settings if necessary, i.e. when using another method than ACME
> +        # but enable them by default, as sensitive login and piwik data should not be transmitted in clear text.
> +        forceSSL = mkDefault true;

Strangely, the mkDefault options here don't behave like needed: When the user specifies services.piwik.ngnix = {};, this results in adSSL being false, i.e. the default value specified in the original submodule definition at web-servers/nginx/vhost-options.nix. ☹️ On the contrary, root = mkForce… results in the piwik definition.

I don't understand why this happens. Shouldn't a mkOption = { default = false; … }; be equivalent to a mkDefaultOption, and therefore be overwritten by a mkDefault?

By trial and error, I found out the priority has to be less than 100 for the options here to be used when no option is specified. So that's why mkForce works. By searching through the code I now know that 100 is the default priority when no priority is specified. But then of course, if I use a priority < 100, the user can't overwrite it easily anymore.

So still out of ideas how to solve this. ☹️

(copied from https://github.com/NixOS/nixpkgs/pull/28749#discussion_r136179899 which is not visible anymore due to code updates)
