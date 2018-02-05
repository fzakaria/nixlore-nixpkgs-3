From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Mon, 05 Feb 2018 03:53:24 +0000
Message-ID: <34467.c362975123@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-362975123
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried with zsh and still can't reproduce it. Here's the config
```nix
{ config, pkgs, ...}:

{
  imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];

  networking.hostName = "vmhost";
 
  users.extraUsers.vm = {
    isNormalUser = true;
    password = "vm";
    shell = "${pkgs.zsh}/bin/zsh";
  };

  services.emacs = {
    enable = true;
    defaultEditor = true;
  };

  programs.zsh = {
    enable = true;
    enableAutosuggestions = true;
    syntaxHighlighting.enable = true;
  };

}
```
I can't think of any reason why the environment would be different in a vt, unless something in your shell setup is specifically doing this.
