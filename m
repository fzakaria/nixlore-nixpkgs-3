From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing VirtualBox from unstable
Date: Tue, 04 Jul 2023 07:50:47 +0000
Message-ID: <35440.c1619719947@nixpkgs.nixlore.dev>
In-Reply-To: <35440@nixpkgs.nixlore.dev>
References: <35440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35440#issuecomment-1619719947
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the problem by simply removing the `kernel` argument from `inherit (config.boot) kernel`. Then I had some problems regarding the `allowUnfree` setting and infinite recursions, but now it seems to work (I have to set the value twice though, but I can live with that):
```
{ config, pkgs, lib, ... }:
let
  nixos2205 = import <nixos-22.05> {
    config.allowUnfree = true;
  };
in {
  
  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: {
      virtualbox = nixos2205.virtualbox.override {
        inherit (config.boot);
      };
      virtualboxExtpack = nixos2205.virtualboxExtpack.override {
        inherit (config.boot);
      };
    };
  };

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;

  ...
}
```
