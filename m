From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook service
Date: Wed, 02 Nov 2016 20:17:22 +0000
Message-ID: <10713.c257985752@nixpkgs.nixlore.dev>
In-Reply-To: <10713@nixpkgs.nixlore.dev>
References: <10713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10713#issuecomment-257985752
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rehno-lindeque notebook extensions are a pain and I'm not sure how to package them in nix. I heard rumors that they're moving to NPM which, as terrible as it sounds, might make it easier for us to package extensions.

@FRidh I'd like to revive this. For comparison I'll paste my `dask-worker` code that I use privately. The idea (which works fairly well for me) is to provide a python env for each notebook server. E.g. we'd use it like:

``` nix
services.jupyter.notebooks = {
  sklearn = { pythonEnv = python.buildEnv.override { extraLibs = [ scikitlearn ]; }; port = 8888; };
  flask = { pythonEnv = python.buildEnv.override { ... }; port = 8889; };
}; 
```

and start one jupyter server per environment. The code could look roughly like this:

``` nix
{ config, pkgs, lib, ... }:
with lib;
{
  options = {
    services.dask = {
      workers = mkOption {
        default = {};
        type = types.attrsOf (types.submodule ({config, options, name, ...}: {
          options = {
            aliases = mkOption {
              type = types.listOf types.str;
              default = [name];
              example = literalExample ''[ "low-memory" "gpu" ]'';
              description = "List of aliases for this worker.";
            };
            pythonEnv = mkOption {
              type = types.package;
              description = ''
            python environment created with pkgs.python.buildEnv.
            Must contain distributed package.
          '';
            };
            scheduler = mkOption {
              type = types.str;
              default = "127.0.0.1:8786";
              description = "scheduler address.";
            };
            nthreads = mkOption {
              type = types.nullOr types.int;
              default = null;
              description = "number of cores to use";
            };
          };
        }));
      };
    };
  };

  config = {
    users.extraUsers.dask-worker =  {
      description = "dask worker";
      createHome = true;
      home = "/var/lib/dask-worker";
    };

    systemd.services = let
      services = mapAttrsToList (name: cfg: nameValuePair "dask-worker@${name}" (
        let
          names = concatMapStrings (x: "  --name " + x) cfg.aliases;
          maybeNThreads = if cfg.nthreads == null then "" else "--nthreads ${toString cfg.nthreads}";
        in {
          wantedBy = [ "multi-user.target" ];
          requires = [ "network.target" ];
          after = [ "network.target" ];
          serviceConfig = {
            ExecStart = "${cfg.pythonEnv}/bin/dask-worker ${maybeNThreads} ${names} ${cfg.scheduler}";
            User = "dask-worker";
            Restart = "always";
            PrivateTmp = true;
          };
        }
      )) config.services.dask.workers;
    in listToAttrs services;
  };
}
```

What do you think?
