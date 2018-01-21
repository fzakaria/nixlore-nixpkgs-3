From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 21 Jan 2018 19:16:26 +0000
Message-ID: <34084.c359272569@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359272569
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to build though. 
```
$ nixos-rebuild build-vm -I nixpkgs=./nixpkgs -I nixos-config=./test.nix 
building Nix...
building the system configuration...
error: value is a function while a set was expected, at /home/balsoft/Документы/nixpkgs/lib/modules.nix:450:12
(use ‘--show-trace’ to show detailed location information)
```
test.nix:
```nix
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    binutils
  ];
  services.xserver = {
    enable = true;
    desktopManager.xfce = {
      enable = true;
    };
  };
  users.extraUsers.u = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
  };
}
```
