From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Tue, 01 Feb 2022 17:52:34 +0000
Message-ID: <34084.c1027123155@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1027123155
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Hi! I have few more questions!

1. `chrome-remote-desktop` requires the system to have `~/.config/chrome-remote-desktop`. In what phase should the  `mkdir -p ~/.config/chrome-remote-desktop` command be put in [default.nix](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix)? 

2. Is it ok to put `mkdir -p ~/.config/chrome-remote-desktop` in [default.nix](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix)? I have a feeling that it is wrong because it is interacting with my home directory. Any suggestion or standard way to proceed?

3. The code works well with `nixpkgs.url = "github:nixos/nixpkgs/nixos-21.05"` and `nixos-21.11` in my `flake.nix` but not with `nixos-unstable`. With `nixos-unstable`, symptoms are as follows.
The `chrome-remote-desktop` service runs well on my laptop since the setting of device name and password works well as the below picture. 
![Selection_004](https://user-images.githubusercontent.com/35622998/152025255-16ef1062-7c21-4921-ba63-c38032d46086.jpg)
Even other devices (iPad, Android phone) recognize that the service in the laptop is running. When I change the name of the laptop ( `sepiabrown-nnix` in the picture), other devices recognize the change of the name. But the problem is when I enter the correct pin when accessing with other devices, access fails with the error that "The access code is invalid. Please try again.". 
In this situation, how do I debug? Do I have to make overlays with different releases (`nixos-21.11` and `nixos-unstable`) of [`preFixup`](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix-L54) packages and test each packages? For example, try a overlay with [`glib`](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix-L56) of release `nixos-unstable` where other packages are fixed to `nixos-21.11`. If it works, then go onto the next package [`pam`](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix-L57) of release `nixos-unstable` where other packages are fixed to `nixos-21.11` , so on and so forth. (BTW, I have changed  [`gnome3.gtk`](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix-L61) [`gnome3.dconf`](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix-L62) to `gtk3` and `dconf` according to your [commit](https://github.com/NixOS/nixpkgs/commit/f49d95382eea61da124df341f7c800fe29ee3263). `nixos-21.05`, `nixos-21.11` worked but `nixos-unstable` didn't work)

Thank you for your kind help in advance!
