From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: Wait for daemon to stop
Date: Tue, 07 Aug 2018 20:23:51 +0000
Message-ID: <44631.rc208372727@nixpkgs.nixlore.dev>
In-Reply-To: <44631.patch.943786eccf39@nixpkgs.nixlore.dev>
References: <44631@nixpkgs.nixlore.dev> <44631.patch.943786eccf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44631#discussion_r208372727
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -124,10 +134,12 @@ in
>  
>        serviceConfig = {
>          User    = "terraria";
> -        Type = "oneshot";
> -        RemainAfterExit = true;
> +        Type = "forking";
> +        GuessMainPID = true;
> +        CapabilityBoundingSet = "";

The capability changes seem strictly unrelated.  I'd also expect this to be moot seing as the process runs as non-root to begin with, is there some way it can gain capabilities?
