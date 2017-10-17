From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udiskie fails to mount devices after upgrade
Date: Tue, 17 Oct 2017 12:27:08 +0000
Message-ID: <30506.c337215054@nixpkgs.nixlore.dev>
In-Reply-To: <30506@nixpkgs.nixlore.dev>
References: <30506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30506#issuecomment-337215054
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my udisks2 & udiskie configuration:

``` nix
{ config, pkgs, ... }:
let
  wrapSystemdScript = (
    program: ''
      source ${config.system.build.setEnvironment}
      exec ${program}
    ''
  );
in rec {
  environment.systemPackages = with pkgs; [
    udiskie
    udisks2
    lxqt.lxqt-openssh-askpass
  ];
  services = {
    udisks2.enable  = true;
  };
  systemd.user.services = {
    udiskie = {
      description = "Mounts disks in userspace with udisks";
      serviceConfig = {
        Type    = "simple";
        Restart = "always";
      };
      script = wrapSystemdScript ''
        ${pkgs.udiskie}/bin/udiskie \
          -2                        \
          --smart-tray              \
          --automount               \
          --no-config               \
          --no-password-cache       \
          --no-notify               \
          --password-prompt ${pkgs.lxqt.lxqt-openssh-askpass}/bin/lxqt-openssh-askpass
      '';
      wantedBy = [ "default.target" ];
    };
  };
  users.extraUsers.user = {
    extraGroups = [
      "plugdev"
    ];
  };
  users.extraGroups.plugdev = { };
}
```
