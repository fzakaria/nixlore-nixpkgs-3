From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for reloadable services
Date: Thu, 12 Jan 2017 20:07:08 +0000
Message-ID: <1988.c272268908@nixpkgs.nixlore.dev>
In-Reply-To: <1988@nixpkgs.nixlore.dev>
References: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988#issuecomment-272268908
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @spinus I've managed to create reloadable config for postgresql. I'll post part of a module here, that does proper overrides of default nixos postgresql (so you can use it as module)

```
      systemd.services.postgresql.script =
      let
        cfg = config.services.postgresql;
      in lib.mkForce ''
         # Initialise the database.
         if ! test -e ${cfg.dataDir}/PG_VERSION; then
           initdb -U root
           # See postStart!
           touch "${cfg.dataDir}/.first_startup"
         fi
         ${lib.optionalString (cfg.recoveryConfig != null) ''
           ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
             "${cfg.dataDir}/recovery.conf"
         ''}
          exec postgres
      '';
      systemd.services.postgresql.wants = [ "postgresql-config.service" ];
      systemd.services.postgresql.after = [ "postgresql-config.service" ];

      systemd.services.postgresql-config =
      let
        cfg = config.services.postgresql;
        configFile = pkgs.writeText "postgresql.conf"
          ''
            hba_file = '${cfg.dataDir}/pg_hba.conf'
            log_destination = 'stderr'
            port = ${toString cfg.port}
            ${cfg.extraConfig}
          '';
      in lib.mkIf config.services.postgresql.enable {
        script = ''
          ln -sf ${pkgs.writeText "pg_hba.conf" cfg.authentication} ${cfg.dataDir}/pg_hba.conf
          ln -sf ${configFile} ${cfg.dataDir}/postgresql.conf
          chown -h postgres:postgres ${cfg.dataDir}/pg_hba.conf
          chown -h postgres:postgres ${cfg.dataDir}/postgresql.conf
          ${pkgs.systemd}/bin/systemctl reload postgresql.service || true
          echo finished
        '';
        serviceConfig.User = "root";
        serviceConfig.RemainAfterExit = true;
      };
```

I didn't want to do `sed`-like things with nix options, so I just copied scripts and configs from default `postgresql.nix`. But I think this can be abstracted out for other services.
