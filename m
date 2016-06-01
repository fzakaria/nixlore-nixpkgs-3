From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Wed, 01 Jun 2016 22:15:16 +0000
Message-ID: <15174.c223141463@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-223141463
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this config in a vm and things seem fine at nixos-16.09pre84513.2661511, startup time is normal:
```
{ config, lib, pkgs, ... }:

{
  imports = [ <nixos/tests/common/user-account.nix> ]; 

  services.xserver = {
    enable = true;
    desktopManager.xterm.enable = false;
    desktopManager.xfce.enable = true;
  };
}
```
![snapshot2](https://cloud.githubusercontent.com/assets/336631/15727441/bf3a347a-2856-11e6-9810-e35781e709a2.png)
