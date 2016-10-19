From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd.timers: automatically convert string to list
Date: Wed, 19 Oct 2016 01:35:54 +0000
Message-ID: <19668.rc83984160@nixpkgs.nixlore.dev>
In-Reply-To: <19668.rc83984041@nixpkgs.nixlore.dev>
References: <19668@nixpkgs.nixlore.dev> <19668.rc83984041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19668#discussion_r83984160
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -777,15 +777,15 @@ in
> [...]
>      # Generate timer units for all services that have a ‘startAt’ value.
>      systemd.user.timers =
>        mapAttrs (name: service:
>          { wantedBy = [ "timers.target" ];
>            timerConfig.OnCalendar = service.startAt;
>          })
> -        (filterAttrs (name: service: service.startAt != "") cfg.user.services);
> +        (filterAttrs (name: service: service.startAt != []) cfg.user.services);

@NeQuissimus i changed the default to a list and added an apply function that automatically converts strings to a list.
I think the apply function will be called if a module or other user sets the value..
This should hopefully not break anything :see_no_evil:
