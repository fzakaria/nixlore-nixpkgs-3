From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: add missing runtime dependency on six
Date: Sat, 10 Mar 2018 11:43:10 +0000
Message-ID: <36743.c372023638@nixpkgs.nixlore.dev>
In-Reply-To: <36743@nixpkgs.nixlore.dev>
References: <36743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36743#issuecomment-372023638
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

Here is a simple test case:

vm.nix:

```nix
{ pkgs, config, ... }:
{
  services.xserver = {
    autorun = true;

    windowManager.openbox.enable = true;
    displayManager.gdm = {
      enable = true;
      wayland = true;
    };
  };

  users.extraUsers.test = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" ];
    password = "";
  };

  environment.systemPackages = with pkgs; [
    xterm
    gnome3.gnome-calculator
  ];
}
```

Then run `nixos-rebuild build-vm -I nixpkgs=$HOME/nixpkgs -I nixos-config=vm.nix`
