From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Thu, 12 Feb 2026 22:07:41 +0000
Message-ID: <2878.c3893658952@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-3893658952
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have something like this (+ some machinery to generate /etc/passwd etc). Interested in seeing what other people do. Also maybe worth having a more generic mechanism like `useHostResolvConf` to rescue a few files before activation messes them up in `/etc`

```
{ pkgs, lib, config, ... }:
{
  nixpkgs.system = "x86_64-linux";
  boot.isContainer = true;
  networking.firewall.enable = false;
  networking.useHostResolvConf = false;
  security.audit.enable = false;
  services.postgresql.enable = true;
  environment.systemPackages = [ pkgs.systemd ];

  system.activationScripts = {
    # using stdio because it's no longer used in nixos but it does currently
    # run before etc code. Copy to / instead of e.g. /run because /run will
    # not be ready yet.
    stdio = lib.mkForce ''
      mkdir -p /rescued-etc
      echo "[rescueFiles] copying some files "
      cp /etc/hosts -v /rescued-etc/hosts || true
      cp /etc/hostname -v /rescued-etc/hostname || true
      cp /etc/resolv.conf -v /rescued-etc/resolv.conf || true
      echo "[rescueFiles] copying done"
    '';
  };

  environment.etc.hosts.source = lib.mkForce "/rescued-etc/hosts";
  environment.etc.hostname.source = lib.mkForce "/rescued-etc/hostname";
  environment.etc."resolv.conf".source = lib.mkForce "/rescued-etc/resolv.conf";
}
```
