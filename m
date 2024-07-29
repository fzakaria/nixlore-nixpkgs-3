From: "SymphonySimper" <SymphonySimper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allow services.mingetty.autologinUser to only work on certain ttys
Date: Mon, 29 Jul 2024 04:34:53 +0000
Message-ID: <81552.c2254925328@nixpkgs.nixlore.dev>
In-Reply-To: <81552@nixpkgs.nixlore.dev>
References: <81552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81552#issuecomment-2254925328
X-GitHub-Login: SymphonySimper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just dropping it here. This skips username prompt for tty1. 

```nix
{ pkgs, ... }:
let
  username = "nixos";
in
{
  # Default username for all tty
  # services.getty = {
  #   loginOptions = "-p -- ${username}";
  #   extraArgs = [
  #     "--noclear"
  #     "--skip-login"
  #   ];
  # };

  # Skip username only for tty1
  systemd.services."getty@tty1" = {
    overrideStrategy = "asDropin";
    serviceConfig.ExecStart = [
      ""
      "@${pkgs.util-linux}/sbin/agetty agetty --login-program ${pkgs.shadow}/bin/login -o '-p -- ${username}' --noclear --skip-login %I $TERM"
    ];
  };
}
```
