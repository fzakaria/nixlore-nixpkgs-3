From: "jnoortheen" <jnoortheen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Sat, 11 Jul 2020 13:17:54 +0000
Message-ID: <75867.c657061061@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-657061061
X-GitHub-Login: jnoortheen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped into the same issue. 

> Experienced this evaluation error when bumping to 20.03. Not yet knowing what this actually implies, I'm currently working around this by setting:
> 
> ```nix
> { config, pkgs, ... }: {
>   services.xserver.desktopManager.plasma5.enable = true;
>   services.xserver.desktopManager.gnome3.enable = true;
>   programs.ssh.askPassword = pkgs.lib.mkForce "${pkgs.plasma5.ksshaskpass.out}/bin/ksshaskpass";
> }
> ```

this fixes the issue just after removing the gnome3 line.

![image](https://user-images.githubusercontent.com/6702219/87224955-f4f66f80-c3a6-11ea-9ca0-c0846850a0f9.png)
