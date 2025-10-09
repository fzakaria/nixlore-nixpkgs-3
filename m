From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:36:16 +0000
Message-ID: <429780.rc2416826972@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.2737917b27bf@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.2737917b27bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416826972
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009133616.xtlmc4-nwx9p9EGmUBBy0YAN9dMZXHn2R6fj3rCwbm0@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +      partOf = lib.optional config.networking.firewall.enable "firewall.service";
> +
> +      serviceConfig = {
> +        Restart = "always";
> +        ExecStart = "${cfg.package} --port ${cfg.port} --cache-dir ${cfg.cacheLocation}";
> +
> +        DynamicUser = true;

Would probably be good to give the user a name.

```suggestion
        DynamicUser = true;
        User = "fail2ban-dashboard";
```
