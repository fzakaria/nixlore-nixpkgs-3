From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex-mpv-shim user service
Date: Wed, 08 Apr 2020 20:57:21 +0000
Message-ID: <84752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84752
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`plex-mpv-shim` is now available as a binary on the `unstable` branch. It is an HTTP server, and should be enabled as a service

I have managed to create a service with the following module:
```nix
{ pkgs, config, lib, ... }:
let cfg = config.services.plex-mpv-shim;
in with lib; {
  options.services.plex-mpv-shim = { enable = mkEnableOption "plex-mpv-shim service"; };
  config = mkIf cfg.enable {
    systemd.user.services.plex-mpv-shim = {
      # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd-unit-options.nix#L63
      # https://github.com/markuskowa/NixOS-QChem/blob/ca5f6ab24d3011e868b38b8023c5ae51679a6202/template_module.nix
      wantedBy = [ "multi-user.target" ];
      description = "HTTP server connecting Plex to MPV client";
      serviceConfig = { ExecStart = "${pkgs.plex-mpv-shim}/bin/plex-mpv-shim"; };
    };
  };
}
```

Currently, this can be started manually with `systemctl --user start plex-mpv-shim`.

I think it is reasonable that this be a _user_ service, and that we should declaratively perform `systemctl --user start plex-mpv-shim` somehow. Making it a non-user service means that Plex can _find_ it, but MPV does not show up for the user.

Unfortunately `wantedBy = [ "multi-user.target" ]` is insufficient to start this automatically upon `services.plex-mvp-shim.enable = true`. 

I am new to NixOS services so I could use some help here. If you are familiar with user services, could you help me fix this module and submit it as a PR to `nixpkgs`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84752
