From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 08:28:40 +0000
Message-ID: <30128.c334919532@nixpkgs.nixlore.dev>
In-Reply-To: <30128@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#issuecomment-334919532
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I built a simple test VM using the following expression to confirm this change:

``` nix
{
  xautolock = { pkgs, ... }: with pkgs; {
    environment.systemPackages = [ pkgs.i3lock ];

    users.extraUsers.vm = {
      password = "vm";
      extraGroups = [ "wheel" ];
      isNormalUser = true;
    };

    services.xserver = {
      enable = true;
      windowManager = {
        i3.enable = true;
        default = "i3";
      };
      desktopManager = {
        xterm.enable = false;
        default = "none";
      };
      xautolock = {
        enable = true;
        enableNotifier = true;
        locker = "i3lock";
        killer = "systemctl suspend";
        notifier = "notify-send 'abc'";
      };
    };
  };
}
```
