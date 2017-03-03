From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron-module: Add fcron user. Fixes #23320
Date: Fri, 03 Mar 2017 15:19:50 +0000
Message-ID: <23413.rc104173311@nixpkgs.nixlore.dev>
In-Reply-To: <23413.patch.dfae4fc89a04@nixpkgs.nixlore.dev>
References: <23413@nixpkgs.nixlore.dev> <23413.patch.dfae4fc89a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23413#discussion_r104173311
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
> @@ -105,6 +105,10 @@ in
>        ];
>  
>      environment.systemPackages = [ pkgs.fcron ];
> +    users.extraUsers.fcron = {
> +      isNormalUser = true;

Why does it need to be a normal user?
