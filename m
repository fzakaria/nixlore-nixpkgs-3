From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Mon, 07 Sep 2026 11:01:19 +0000
Message-ID: <429780.rc3949061358@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3949061358
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260907110119.WV-HRapSfD1pDXO7bGXCS8XqqS7aJ9AVrLZ_aJ8jI1Y@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,98 @@
> [...]
> +              cache-dir = "/var/cache/fail2ban-dashboard";
> +              socket = config.services.fail2ban.daemonSettings.Definition.socket;
> +            };
> +          in
> +          "${lib.getExe cfg.package} ${args}";
> +
> +        DynamicUser = true;
> +        User = "fail2ban-dashboard";

It should be possible to add this to the list of supplementary groups now to get rw access to fail2ban's management socket

```suggestion
        User = "fail2ban-dashboard";
        SupplementaryGroups = [ "fail2ban" ];
```
