From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-init NixOS module: fix (I think) race condition with network
Date: Thu, 16 Feb 2017 22:00:42 +0000
Message-ID: <22869.rc101637714@nixpkgs.nixlore.dev>
In-Reply-To: <22869.rc101538703@nixpkgs.nixlore.dev>
References: <22869@nixpkgs.nixlore.dev> <22869.rc101538703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22869#discussion_r101637714
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -43,7 +41,18 @@ let
> [...]
> +    wantedBy = [ "sshd.service" ];
> +    after = [ "network-online.target" ];
> +    requires = [ "network-online.target" ];
> + 
> +    restartIfChanged = false;
> +    unitConfig.X-StopOnRemoval = false;
> +
> +    serviceConfig.Type = "oneshot";

Just a follow-up to this: semantically, I think it makes sense to think of a unit of this type being in the "started" state to signifiy that the post-condition it establishes holds ("foo is initialized"); if the post-condition continues to hold after `MAINPID` exits, it should `RemainAfterExit`. On a more practical note, I suppose it's more about avoiding unnecessary work (or, worst-case, clobber state for already running services, in case the init is destructive).
