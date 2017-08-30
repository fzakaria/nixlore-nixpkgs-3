From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/piwik: Adjust to recent NixOS changes, use nginx's virtualHost instead of replicating
Date: Wed, 30 Aug 2017 21:20:35 +0000
Message-ID: <28749.rc136192949@nixpkgs.nixlore.dev>
In-Reply-To: <28749.rc136182321@nixpkgs.nixlore.dev>
References: <28749@nixpkgs.nixlore.dev> <28749.rc136182321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28749#discussion_r136192949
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

(Was merged a little too early when the original comment went invisible, but as the situation improved from “totally broken” to “broken if you did not explicitly configured SSL but expect it to be default“ and can do that as a workaround for the time being, I guess we can leave it that way. I'll try do deliver a fix in a new PR asap.)
