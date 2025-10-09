From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:26:04 +0000
Message-ID: <429780.rc2416795072@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416795072
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009132604.ZD4Jbf1Ncg_UH34cmBZ0ZIC6VALaWMOzxy43fZTOBnc@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +        example = 3001;
> +      };
> +
> +      cacheLocation = lib.mkOption {
> +        type = lib.types.path;
> +        description = "The path of the folder where fail2ban-dashboard caches data in";
> +        default = "/var/lib/fail2ban-dashboard/cache";
> +      };

Are there many users who are going to want to configure this? If someone really needs to put it on another drive or something, they could probably just mount the drive where the cache is, or bindmount a directory over there, right?

In any case, I think the default should be `/var/cache/fail2ban-dashboard`, maybe add `CacheDirectory = "fail2ban-dashboard";` to `serviceConfig`.
