From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 15:09:38 +0000
Message-ID: <429780.rc3959371682@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959371682
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908150938.C1Xg3p5nTczr6JVE8IwnGSyYMnOzdYMdy6y043xpeQ8@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +          let
> +            args = lib.cli.toGNUCommandLineShell { } {
> +              port = cfg.port;
> +              cache-dir = "/var/cache/fail2ban-dashboard";
> +              socket = config.services.fail2ban.daemonSettings.Definition.socket;
> +            };
> +          in
> +          "${lib.getExe cfg.package} ${args}";

```suggestion
        ExecStartPre = let
          authPasswordPlaceholder = "@AUTH_PASSWORD@";
          configFile = settingsFormat.generate "fail2ban-dashboard-config.toml" (
            if cfg.authPasswordFile != null then
              cfg.settings // { auth-password = authPasswordPlaceholder; }
            else
              cfg.settings
          );
        in
          [
            "${lib.getExe' pkgs.coreutils "install"} -m 0600 '${configFile}' /run/fail2ban-dashboard/config.toml"
          ]
          ++ lib.optional (cfg.authPasswordFile != null) (
            "${lib.getExe pkgs.replace-secret} '${authPasswordPlaceholder}' \${CREDENTIALS_DIRECTORY}/auth-password /run/fail2ban-dashboard/config.toml"
          );
        ExecStart = lib.getExe cfg.package;
        
        LoadCredential = lib.optional (
          cfg.authPasswordFile != null
        ) "auth-password:${cfg.authPasswordFile}";
```
