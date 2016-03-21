From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update default version of gnupg to 2.1.x
Date: Mon, 21 Mar 2016 17:57:33 +0000
Message-ID: <14012.c199402924@nixpkgs.nixlore.dev>
In-Reply-To: <14012@nixpkgs.nixlore.dev>
References: <14012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14012#issuecomment-199402924
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @ttuegel 

I snagged the following (plus some tweaks of my own) from @ttuegel's configuration; might it make sense to provide a similar service in NixOS?

``` nix
# inspired by: https://github.com/ttuegel/nixos-config/blob/master/gpg-agent.nix
{ config, lib, pkgs, ... }:

with lib;

let

  cfg = config.programs.gpg-agent;

  startGpgAgent = pkgs.writeScript "start-gpg-agent"
    ''
        #!/bin/sh
        ${pkgs.gnupg21}/bin/gpg-agent \
            --enable-ssh-support \
            --pinentry-program ${pkgs.pinentry}/bin/pinentry-gtk-2 \
            --allow-loopback-pinentry \
            --daemon
    '';

in

{
  options = {

    programs.gpg-agent = {
      enable = mkEnableOption "gpg-agent";
    };

  };

  config = mkIf cfg.enable {

    programs.ssh.startAgent = mkDefault false;
    services.xserver.startGnuPGAgent = mkDefault false;

    systemd.user.services = {
      gpg-agent = {
        description = "Secret key management for GnuPG";
        enable = true;
        serviceConfig = {
          Type = "forking";
          ExecStart = "${startGpgAgent}";
          ExecStop = "${pkgs.procps}/bin/pkill -u %u gpg-agent";
          Restart = "always";
        };
        wantedBy = [ "default.target" ];
      };
    };

    environment.extraInit = ''
      if [ -n "$TTY" -o -n "$DISPLAY" ]; then
          ${pkgs.gnupg21}/bin/gpg-connect-agent updatestartuptty /bye >/dev/null 2>&1
      fi

      if [ -z "$SSH_AUTH_SOCK" ]; then
          export SSH_AUTH_SOCK="$HOME/.gnupg/S.gpg-agent.ssh"
      fi
    '';

    assertions =
      [ { assertion = !(config.programs.ssh.startAgent && cfg.enable);
          message =
            ''
              The OpenSSH agent and this custom GnuPG agent cannot be started both. Please
              choose between ‘programs.ssh.startAgent’ and ‘programs.gpg-agent.enable’.
            '';
        }
        { assertion = !(config.services.xserver.startGnuPGAgent && cfg.enable);
          message =
            ''
              The default GnuPG agent and this custom GnuPG agent cannot be started both. Please
              choose between ‘services.xserver.startGnuPGAgent’ and ‘programs.gpg-agent.enable’.
            '';
        }
      ];

  };
}
```
