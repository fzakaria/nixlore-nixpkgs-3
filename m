From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Mon, 10 Jan 2022 18:50:11 +0000
Message-ID: <34084.c1009240688@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1009240688
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your detailed answer!

I have two additional questions.

1. Without those 6 lines (`substituteInPlace ~~`), you need to configure `~/.chrome-remote-desktop-session` to make it work.
Configuring  `~/.chrome-remote-desktop-session` was already done by @mlen here [https://gist.github.com/mlen/b82b8f53d4084686d0f004664a095edb#file-chrome-remote-desktop-session](https://gist.github.com/mlen/b82b8f53d4084686d0f004664a095edb#file-chrome-remote-desktop-session). But the code depends heavily on `awk` which made the code not applicable to plasma setting. Both `lightdm` and `sddm` have the necessary code parts for `~/.chrome-remote-desktop-session` in `nixos/modules/services/x11/display-managers/default.nix` at
[`Exec=${script}`](https://github.com/NixOS/nixpkgs/blob/acbc33e84f7ceddccd689b89a85829fa29034b79/nixos/modules/services/x11/display-managers/default.nix#L476) which is elaborated in [`xsession = dm: wm: pkgs.writeScript "xsession" ''`](https://github.com/NixOS/nixpkgs/blob/acbc33e84f7ceddccd689b89a85829fa29034b79/nixos/modules/services/x11/display-managers/default.nix#L430-L452) Is there any method to refer to the `xsession` script file generated in the `/nix/store`?
The best way that I can think of is by finding `(builtins.elemAt nixosConfigurations.MyFlakeName.config.services.xserver.displayManager.sessionPackages 0).outPath` in `nix repl` and from there, you `cd` into the path and `vim share/xsessions/plasma5.desktop` and find `Exec =` part.. which is not an easy solution. 

2. This question is not directly related to the issue.
In the code [`apply = val: {`](https://github.com/NixOS/nixpkgs/blob/acbc33e84f7ceddccd689b89a85829fa29034b79/nixos/modules/services/x11/display-managers/default.nix#L253) in `nixos/modules/services/x11/display-managers/default.nix`, why are variables `wrapper`, `desktops`, `sessionNames`, `autologinSession` under `apply`? Since `val` is used nowhere, I don't understand why `apply` should be used. There seems to be lack of documentation for `apply`. Can you explain or direct me to the documentation on how `apply` works and the reason why `apply` is used here?
