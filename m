From: "jerome-diver" <jerome-diver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Sun, 12 Apr 2020 12:41:10 +0000
Message-ID: <66859.rc407192789@nixpkgs.nixlore.dev>
In-Reply-To: <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r407192789
X-GitHub-Login: jerome-diver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
> @@ -0,0 +1,156 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = (config.services.xserver.desktopManager.xfce.enable == false);
> +        message = "You cannot enable both Xfce 4.12 and Xfce 4.14. Please use either services.xserver.desktopManager.xfce4-14.enable or services.xserver.desktopManager.xfce.enable standalone.";

@volth it should be possible to increase multi versions to be installed by this concept:
```
version = [ 4.12 4.14 ];
```
@jtojnar i understand better your explication on that point. It is then a choice (maybe a good choice to for most of the situations/users). I'm thinking that what can do the maximum can also choose to do the minimum, but if the limitation is minimum, we can not do the maximum.
It is an idea, but i'm not NixOS dev, so i can not push more ahead this idea (i also don't know devs implication to go to maintain this kind of quick idea who should be not adapted to the situation).
I understand better, thank you for your explication around this subject.
I can see that if i do en error like:
```
nix-env -S 0
```
i break the user config. And the solution is to delete ~/.nix-profile symbolic link and re-start.
So i can see that there is maybe many other priorities to fix or to go for TDD codes for make NixOS stronger out of the box. 
I still follow the evolution of NixOS because i see this distro to have many very good ideas. 
Thank you for your great job.
