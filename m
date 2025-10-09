From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:44:01 +0000
Message-ID: <429780.rc2416850656@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.9a28f661b36b@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.9a28f661b36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416850656
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009134401.ASO8hI1cwOG2zdIm__HFdPBqHcY8f2sSSg12RW01X5Y@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = lib.optionals config.services.fail2ban.enable [ "fail2ban.service" ];
> +
> +      partOf = lib.optional config.networking.firewall.enable "firewall.service";
> +
> +      serviceConfig = {
> +        Restart = "always";
> +        ExecStart = "${cfg.package} --port ${cfg.port} --cache-dir ${cfg.cacheLocation}";

Let's escape the args (in case of spaces in the paths). Also, neither `${cfg.package}` nor `${cfg.port}` is correct, one needs `lib.getExe`, the other would've needed a `toString`.

```suggestion
        ExecStart = let
          args = lib.cli.toGNUCommandLineShell { } {
            port = cfg.port;
            cache-dir = cfg.cacheLocation;
            socket = config.services.fail2ban.daemonSettings.Definition.socket;
          };
        in "${lib.getExe cfg.package} ${args}";
```
