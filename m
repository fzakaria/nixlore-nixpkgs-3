From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpu-freq: Try powersave if ondemand is not available
Date: Thu, 29 Dec 2016 04:21:35 +0000
Message-ID: <21423.rc94100600@nixpkgs.nixlore.dev>
In-Reply-To: <21423.patch.3e7ac3b394c6@nixpkgs.nixlore.dev>
References: <21423@nixpkgs.nixlore.dev> <21423.patch.3e7ac3b394c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21423#discussion_r94100600
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -69,9 +69,6 @@ in
>  
>    config = mkIf cfg.enable {
>  
> -    # FIXME: Implement powersave governor for sandy bridge or later Intel CPUs
> -    powerManagement.cpuFreqGovernor = mkDefault "ondemand";
> -

Probably should keep this, since almost nobody reruns the config generator.
