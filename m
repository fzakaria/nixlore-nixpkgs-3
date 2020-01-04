From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Sat, 04 Jan 2020 15:41:52 +0000
Message-ID: <75539.c570795317@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-570795317
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar: A `systemd` service specification is one example of where you can use this:

```nix
{ config, lib, pkgs, ... }:

let
  cfg = config.services.example;

  options = { inherit (cfg) host port; };

in
  { options.services.example = {
      enable = lib.mkEnableOption "example";

      host = lib.mkOption { ... };

      port = lib.mkOption { ... };
    };

    config.systemd.services.example = lib.mkIf cfg.enable {
      wantedBy = [ "multi-user.target" ];

      script = ''
        ${pkgs}/bin/example${lib.toGNUCommandLine options}
      '';
    };
  }
```
