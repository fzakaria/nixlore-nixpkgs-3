From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus does not work with any toolkit
Date: Sat, 01 Oct 2016 17:27:17 +0000
Message-ID: <19134.c250925067@nixpkgs.nixlore.dev>
In-Reply-To: <19134@nixpkgs.nixlore.dev>
References: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134#issuecomment-250925067
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### kde5

configuration.nix

same as previous, except xserver block

```
  services.xserver = {
    enable = true;
    layout = "jp";
    videoDrivers = ["intel"];

    desktopManager.default = "none";
    desktopManager.xterm.enable = false;
    displayManager.slim.enable = true;
    desktopManager.kde5.enable = true;
  };
```

command:

```
# nixos-rebuild build-vm -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/6c34d85.tar.gz -I nixos-config=/tmp/ibus.nix
# ./result/bin/run-nixos-vm -m 4000
```

result:

![kde5](https://s14.postimg.org/sf6gdnu3l/kde5.png)
