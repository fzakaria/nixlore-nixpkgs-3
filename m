From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Thu, 23 Jan 2020 04:32:53 +0000
Message-ID: <78346.rc369927530@nixpkgs.nixlore.dev>
In-Reply-To: <78346.rc369911156@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev> <78346.rc369911156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#discussion_r369927530
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -68,21 +77,18 @@ in
> [...]
> +          manage = "desktop";
> +          start = d.start
> +          + optionalString (needBGCond d) ''
> +            if [ -e $HOME/.background-image ]; then
> +              ${pkgs.feh}/bin/feh --bg-${cfg.wallpaper.mode} ${optionalString cfg.wallpaper.combineScreens "--no-xinerama"} $HOME/.background-image
> +            else
> +              # Use a solid black background as fallback
> +              ${pkgs.xorg.xsetroot}/bin/xsetroot -solid black

So yeah, I think that PR was the wrong solution to that problem. And I can't reproduce the issue from that PR. Using the current version of the PR without the fallback branch and the following config:
```nix
{
  services.xserver = {
    enable = true;
    displayManager.sddm.enable = true;
    windowManager.i3.enable = true;
  };

  users.users.demo = {
    initialPassword = "";
    isNormalUser = true;
  };
}
```

I get the following after logging in:

![2020-01-23_05-31](https://user-images.githubusercontent.com/20525370/72956860-a8d85400-3da1-11ea-97b7-d16a77eee584.png)
