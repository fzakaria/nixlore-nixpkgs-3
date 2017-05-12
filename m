From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Fri, 12 May 2017 09:25:30 +0000
Message-ID: <25648.c301028912@nixpkgs.nixlore.dev>
In-Reply-To: <25648@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#issuecomment-301028912
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to test your change (sry for the delay :/)

I built a VM using the following configuration:

``` nix
{config, pkgs, ...}:
{
  # You need to configure a root filesytem
  fileSystems."/".label = "vmdisk";

  # The test vm name is based on the hostname, so it's nice to set one
  networking.hostName = "vmhost"; 

  # Add a test user who can sudo to the root account for debugging
  users.extraUsers.vm = {
    password = "vm";
    shell = "${pkgs.bash}/bin/bash";
    group = "wheel";
  };
  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };

  environment.systemPackages = with pkgs; [ git lambda-mod-zsh-theme ];

  # this ZSH configuration is used on my laptop as well and works fine there
  programs.zsh = {
    enable = true;

    syntax-highlighting = {
      enable = true;
      highlighters = [ "main" "brackets" "root" "pattern" ];

      patterns = [
        ["rm -rf *" "fg=white,bold,bg=red"]
      ];
    };

    oh-my-zsh = {
      enable = true;
      theme = "lambda-mod";
      custom = with pkgs; "${lambda-mod-zsh-theme}/share";

      plugins = [
        "git"
      ];
    };
  };  
}
```

I created/provisioned the VM using the following command:

```
 NIXOS_CONFIG=`pwd`/vmtest.nix nixos-rebuild -I nixpkgs=$HOME/Projects/nixpkgs/ build-vm 
```

However when running `zsh` in the VM the `oh-my-zsh` plugin uses the default theme and not the lambda theme.
Am I doing something wrong or is there an undetected issue in your change?
