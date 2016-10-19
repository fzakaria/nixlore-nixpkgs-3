From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd.timers: automatically convert string to list
Date: Wed, 19 Oct 2016 01:34:18 +0000
Message-ID: <19668.rc83984041@nixpkgs.nixlore.dev>
In-Reply-To: <19668.patch.8bb4fc1039f8@nixpkgs.nixlore.dev>
References: <19668@nixpkgs.nixlore.dev> <19668.patch.8bb4fc1039f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19668#discussion_r83984041
X-GitHub-Login: NeQuissimus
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

So `startAt` is always a list? We are not breaking any modules with this change? :D
