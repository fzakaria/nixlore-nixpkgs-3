From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:32:46 +0000
Message-ID: <429780.rc2416816495@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416816495
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009133246.DzMYqsI-pdoUhyPTXUlTlBQaPJxjWzqS6JgnxeKw8-0@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +        Restart = "always";
> +        ExecStart = "${cfg.package} --port ${cfg.port} --cache-dir ${cfg.cacheLocation}";
> +
> +        DynamicUser = true;
> +        UMask = "0077";
> +        LockPersonality = true;
> +        LogsDirectory = "fail2ban-dashboard";
> +        LogsDirectoryMode = "0750";

This is not used anywhere either, right?
