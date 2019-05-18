From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Sat, 18 May 2019 02:30:26 +0000
Message-ID: <60100.c493641689@nixpkgs.nixlore.dev>
In-Reply-To: <60100@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#issuecomment-493641689
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be on x11.

![image](https://user-images.githubusercontent.com/24027/57963493-ddcb0780-78f2-11e9-8a11-cc04ecb76a3b.png)

```
$ echo $XDG_SESSION_TYPE
x11

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.09.git.35f1250 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(bbigras): `"home-manager-19.03, unstable-19.09pre177249.dfd8f84aef1"`
 - channels(root): `"nixos-19.03.172396.d740b2ee855"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```
services.xserver.enable = true;
services.xserver.displayManager.gdm.enable = true;
services.xserver.displayManager.gdm.wayland = false;
services.xserver.desktopManager.gnome3.enable = true;
services.xserver.videoDrivers = [ "nvidia" ];
```
