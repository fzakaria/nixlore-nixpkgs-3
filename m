From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:35:48 +0000
Message-ID: <429780.rc2416825608@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416825608
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009133548.lSzzKqvxmVegTFXwGNTzB3bt9rcvSWyQB5aSLs6CR7I@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +      partOf = lib.optional config.networking.firewall.enable "firewall.service";
> +
> +      serviceConfig = {
> +        Restart = "always";
> +        ExecStart = "${cfg.package} --port ${cfg.port} --cache-dir ${cfg.cacheLocation}";
> +
> +        DynamicUser = true;
> +        UMask = "0077";

It is a bit weird to set UMask to `0077` and then set all the directory modes to `0750`. I suppose since the service is `DynamicUser` and has no group defined, it would be better to just set all directory modes to `0700` instead?
