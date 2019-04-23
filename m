From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 19:32:58 +0000
Message-ID: <55413.rc277837653@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277777103@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277777103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277837653
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +        The available configuration options can be found in the environment template file:
> +        https://github.com/dani-garcia/bitwarden_rs/blob/1.8.0/.env.template
> +      '';
> +      apply = config: let cfg = {
> +        dataFolder = "/var/lib/bitwarden_rs";
> +        webVaultEnabled = true;
> +      } // config; in cfg // optionalAttrs (cfg.webVaultEnabled && !(cfg ? webVaultFolder)) {

The downside of always setting `webVaultFolder` is that it would cause it to be installed even when not being used.
