From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/terraria: allow dataDir to be configured
Date: Wed, 27 May 2020 16:48:38 +0000
Message-ID: <89033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89033
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
add `dataDir` option to terraria module

This was requested [on IRC](https://logs.nix.samueldr.com/nixos/2020-05-27#3523335;), and since the `minecraft` module has a [dataDir](https://github.com/NixOS/nixpkgs/blob/711890f1313ac0d77314c9e2b73b3737af47899a/nixos/modules/services/games/minecraft-server.nix#L78) option, I figured this would be appropriate for the terraria module as well.

___

To test this, I used a basic configuration with `nixos-generators`

configuration.nix
``` nix
{ config, lib, pkgs, ... }:
{
  services.sshd.enable = true;
  services.terraria = {
    enable = true;
    dataDir = "/srv/terraria";
  };
  nixpkgs.config.allowUnfree = true;

  networking.firewall.allowedTCPPorts = [ 80 ];
  
  users.users.root.password = "nixos";
  services.openssh.permitRootLogin = lib.mkDefault "yes";
  #services.mingetty.autologinUser = lib.mkDefault "root";
}
```
___

I built the image with `./nixos-generate -c configuration.nix -f vm-nogui --run -I nixpkgs=/home/evanjs/src/nixpkgs` (against a local nixpkgs with my changes)

The vm launches and the terraria service is activated as expected.

systemctl status terraria
``` bash
[root@nixos:~]# systemctl status terraria
● terraria.service - Terraria Server Service
     Loaded: loaded (/nix/store/73rrg3mkc1c4wk5fndlb1x4jlhyml76c-unit-terraria.service/terraria.service; enabled; vendor preset: enabled)
     Active: active (running) since Wed 2020-05-27 16:28:01 UTC; 32s ago
    Process: 729 ExecStart=/nix/store/h72ypgl2sg7p57fj3y2iac6ksvxi3haw-tmux-3.1b/bin/tmux -S /srv/terraria/terraria.sock new -d /nix/store/55h0lqna1fyp4j4sgi0m4zydkqdfigp8-terraria-server-1.4.0.4/bin/TerrariaServer -port 7777 -maxPlayers >
    Process: 737 ExecStartPost=/nix/store/nfirs0yp8vzvg43wg81xym85hqmndhfc-unit-script-terraria-post-start/bin/terraria-post-start (code=exited, status=0/SUCCESS)
   Main PID: 735 (tmux: server)
         IP: 0B in, 0B out
      Tasks: 4 (limit: 411)
     Memory: 267.1M
        CPU: 1.730s
     CGroup: /system.slice/terraria.service
             ├─735 /nix/store/h72ypgl2sg7p57fj3y2iac6ksvxi3haw-tmux-3.1b/bin/tmux -S /srv/terraria/terraria.sock new -d /nix/store/55h0lqna1fyp4j4sgi0m4zydkqdfigp8-terraria-server-1.4.0.4/bin/TerrariaServer -port 7777 -maxPlayers 255 -aut>
             └─736 /nix/store/55h0lqna1fyp4j4sgi0m4zydkqdfigp8-terraria-server-1.4.0.4/bin/TerrariaServer -port 7777 -maxPlayers 255 -autocreate 2

May 27 16:28:01 nixos systemd[1]: Starting Terraria Server Service...
May 27 16:28:01 nixos systemd[1]: Started Terraria Server Service.
```
`terraria.sock`, the only variable (that I can see) that is affected by the location of the `home` option is also present.
``` bash
[root@nixos:~]# ls /srv/terraria/
terraria.sock
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89033
base-commit: 98572a296ba43542a2f1d0f620a7d9503ad8997b
