From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 15:10:18 +0000
Message-ID: <429780.rc3959377633@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959377633
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908151018.o8O-5hUDPNOuuV4n9F8B51TODnBMN-UknOF3jU4sGBI@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +      {
> +        assertion = config.services.fail2ban.enable;
> +        message = ''
> +          fail2ban-dashboard cannot function without fail2ban.
> +        '';
> +      }
> +    ];
> +

```suggestion

    services.fail2ban-dashboard.settings = {
      socket = lib.mkDefault config.services.fail2ban.daemonSettings.Definition.socket;
      cache-dir = lib.mkDefault "/var/cache/fail2ban-dashboard";
    };

```
