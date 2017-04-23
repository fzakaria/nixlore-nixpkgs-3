From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce: delay package selection for pulseaudio volume to nixos modules
Date: Sun, 23 Apr 2017 11:44:51 +0000
Message-ID: <23382.rc112831763@nixpkgs.nixlore.dev>
In-Reply-To: <23382.patch.7c53678ea218@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev> <23382.patch.7c53678ea218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382#discussion_r112831763
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
> @@ -58,17 +58,13 @@ xfce_self = rec { # the lines are very long but it seems better than the even-od
> [...]
> -    pulseaudioSupport = config.pulseaudio or false;
> -  };
> +  xfce4mixer      = callPackage ./applications/xfce4-mixer.nix { };
>    xfce4notifyd    = callPackage ./applications/xfce4-notifyd.nix { };
>    xfce4taskmanager= callPackage ./applications/xfce4-taskmanager.nix { };
>    xfce4terminal   = callPackage ./applications/terminal.nix { };
>    xfce4-screenshooter = callPackage ./applications/xfce4-screenshooter.nix { };
> -  xfce4volumed    = let

I think we should keep `xfce4volumed` for people that aren't using NixOS and are still using xfce applications from nixpkgs. Ditto for keeping the default for `pulseaudioSupport` for `xfce4mixer` above. With the changes in the nixos xfce module you made, this should have no effect on nixos but leave everything as it was before on non-nixos.
