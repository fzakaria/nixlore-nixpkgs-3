From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 18:50:57 +0000
Message-ID: <55413.rc277822625@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277777103@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277777103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277822625
X-GitHub-Login: infinisil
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

Does it matter that `webVaultFolder` is set even when it's not used? Because if it doesn't matter (aka the program just ignores it), you could unconditionally set it.
