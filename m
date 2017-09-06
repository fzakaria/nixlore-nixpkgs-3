From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Wed, 06 Sep 2017 19:08:20 +0000
Message-ID: <24711.c327583901@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-327583901
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner I have the same problem. My whole laptop freezes (not even SysRq works) as soon as I start X with the dedicated GPU disabled.

I worked around this by clearing `wantedBy` and starting the bumblebee service with my desktop session ([link](https://bitbucket.org/dermetfan/nixos-config/src/a1cfdb25af752605160ca10cfecd43374cfef6ae/modules/machines/MSI_PE60-6QE.nix?fileviewer=file-view-default#MSI_PE60-6QE.nix-64)):

```nix
let
  script = pkgs.writeScript "bumblebeeHack.sh" ''
    #! ${pkgs.bash}/bin/bash
    case "$1" in
        start) systemctl start bumblebeed service ;;
        stop)  systemctl stop  bumblebeed service ;;
    esac
  '';
in {
  hardware.bumblebee.enable = true;

  systemd.services.bumblebeed.wantedBy = lib.mkForce [];

  services.xserver.displayManager.sessionCommands = ''
    sudo ${script} start
  '';

  security.sudo.extraConfig = ''
    %${config.users.groups.wheel.name} ALL=(ALL:ALL) NOPASSWD:${script}
  '';

  powerManagement = let
    paused = "/tmp/.bumblebeed-paused";
  in {
    powerDownCommands = ''
      if systemctl is-active bumblebeed; then
          touch ${paused}
          ${script} stop
      fi
    '';

    resumeCommands = ''
      [ -f ${paused} ] && rm ${paused} && ${script} start
    '';

    powerUpCommands = lib.optionalString (!config.boot.tmpOnTmpfs) ''
      [ -f ${paused} ] && rm ${paused}
    '';
  };
}
```

Downside is, after stopping (and restarting) bumblebeed manually optirun no longer works. But when the scripts in `powerDownCommands` and `resumeCommands` do it there's no problem...

```
❯ systemctl stop bumblebeed
❯ systemctl start bumblebeed
❯ optirun test
[ 1089.391504] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied

[ 1089.391557] [ERROR]Aborting because fallback start is disabled.
```
