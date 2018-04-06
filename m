From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Fri, 06 Apr 2018 14:41:16 +0000
Message-ID: <38481.c379274441@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379274441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have enough hard drive space to test with Plasma but it works with xterm:

```nix
{ pkgs, config, ... }: {
  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    displayManager.lightdm.enable = true;
    desktopManager.xterm.enable = true;
  };

  users.extraUsers.j = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
  };

  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 2048;
}
```

![screenshot from 2018-04-06 16-40-53](https://user-images.githubusercontent.com/705123/38427350-4b1482aa-39b9-11e8-9ac2-fd3b5fc94731.png)
