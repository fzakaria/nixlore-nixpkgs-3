From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Mon, 06 Mar 2017 22:29:43 +0000
Message-ID: <22096.c284555284@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#issuecomment-284555284
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I included a screenshot of how it would look like below. 
![image](https://cloud.githubusercontent.com/assets/99988/23632933/0826f680-02c4-11e7-9fcc-9171520ef835.png)

As you see, the warning is _not_ outputted during the nix evaluation phase, but outputted in the activation script.

Reproduce it by:
1. `echo 'deprecated' > .version-unsupported-state`
2. `$(NIX_PATH=nixpkgs=$(pwd):nixos-config=$(pwd)/configuration.nix nix-build nixos -A system)/bin/switch-to-configuration dry-activate`
3. Creating a `configuration.nix` with the following content.
```
{ config, pkgs, ... }: {
  fileSystems."/" = {
    device = "/dev/sda1";
    fsType = "ext4";
  };

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
}
```
