From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM starts slowly when noto-fonts-cjk is installed
Date: Sun, 31 Jan 2016 10:57:00 +0000
Message-ID: <12648.c177465047@nixpkgs.nixlore.dev>
In-Reply-To: <12648@nixpkgs.nixlore.dev>
References: <12648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12648#issuecomment-177465047
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aparten I cannot confirm this in a VM, because for me GDM keeps showing a black screen even on current unstable channel. I was using this expression:
```
let

  config = { config, pkgs, ... }:
    {
      services.xserver.enable = true;
      services.xserver.displayManager.gdm.enable = true;

      users = {
        mutableUsers = false;
        extraUsers.root.password = "";
        extraUsers.user = {
          uid = 1000;
          password = "";
          isNormalUser = true;
        };
      };
    };

  nixos = import <nixpkgs/nixos> {
    configuration = config;
  };

in nixos.vm
```
Can you give a minimal working example of your configuration?
