From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Wed, 13 May 2020 05:44:22 +0000
Message-ID: <84146.c627759148@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-627759148
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I avoid using these options because of their lack of flexibility.

Instead I uses a [Sqitch](https://sqitch.org/) project that contains all the things I need to ensure. I have created a `sqitch` NixOS module to run the deployments:
```nix
{ config, lib, pkgs, ... }:
with lib;
let

  cfg = config.services.sqitch;

  deploymentOptions = {
    options = {
      bundle = mkOption {
        type = types.package;
        example = "pkgs.mybundle";
        description = ''
          PostgreSQL Sqitch bundle to deploy.
        '';
      };

      targetURI = mkOption {
        type = types.str;
        example = "db:pg://postgres@localhost:5432/postgres";
        description = ''
          Database database connection URI of the target. Only PostgreSQL targets are supported.
        '';
      };

      user = mkOption {
        type = types.str;
        default = "postgres";
        description = ''
          User running the Sqitch deployment.
        '';
      };

      group = mkOption {
        type = types.str;
        default = "postgres";
        description = ''
          Group running the Sqitch deployment.
        '';
      };

      requires = mkOption {
        default = [];
        type = types.listOf types.str;
        description = ''
          systemd `Requires=` dependencies to add to the Sqitch deployment service.
        '';
      };

      after = mkOption {
        default = [];
        type = types.listOf types.str;
        description = ''
          systemd `After=` dependencies to add to the Sqitch deployment service.
        '';
      };
    };
  };

in

{
  options = {

    services.sqitch = {

      enable = mkOption {
        type = types.bool;
        default = true;
        description = ''
          Whether to run Sqitch deployments.
        '';
      };

      deployments = mkOption {
        default = { };
        type = with types; attrsOf (submodule deploymentOptions);
        description = ''
          Attribute set of deployments to run. Creates
          <literal>sqitch-''${deployment}.service</literal> systemd units for
          each deployments defined here. Other services can add dependencies
          to those services if they rely on the deployments.
        '';
      };
    };
  };

  config = mkIf (cfg.enable && cfg.deployments != { }) {

    assertions = let
      deployments = (mapAttrsToList (deployment: options: options) cfg.deployments);
    in [
      {
        assertion = all (deployment: hasPrefix "db:pg://" deployment.targetURI) deployments;
        message = ''
          Options `service.sqitch.deployments.<name>.targetURI` must start with "db:pg://" because only PostgreSQL is supported.
        '';
      }
    ];

    environment.systemPackages = [
      pkgs.sqitchPg
    ];

    systemd.services =
    let
      toServicePair = deployment: options:
        let
          deploymentService = {
            description = "Sqitch deployment for ${deployment}";

            requires = options.requires;
            after = options.after;

            path = [
              config.services.postgresql.package
              pkgs.sqitchPg
            ];

            script = ''
              sqitch --cd ${options.bundle} deploy --target ${options.targetURI}
            '';

            serviceConfig = {

              Type = "oneshot";

              RemainAfterExit = true;

              User = options.user;
              Group = options.group;

              PrivateTmp = true;

              ProtectSystem = "strict";
              ProtectHome = true;

              ProtectKernelTunables = true;
              ProtectKernelModules = true;
              ProtectControlGroups = true;

              SyslogIdentifier = "sqitch-${deployment}";
            };
          };
        in {
          name = "sqitch-${deployment}";
          value = deploymentService;
        };
      toServices = deployments: listToAttrs (mapAttrsToList toServicePair deployments);
    in
      toServices cfg.deployments;
  };
}
```
