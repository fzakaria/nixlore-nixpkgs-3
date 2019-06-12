From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nagios: module updates
Date: Wed, 12 Jun 2019 01:35:42 +0000
Message-ID: <62061.rc292718527@nixpkgs.nixlore.dev>
In-Reply-To: <62061.rc292715471@nixpkgs.nixlore.dev>
References: <62061@nixpkgs.nixlore.dev> <62061.rc292715471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62061#discussion_r292718527
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/nagios.nix b/nixos/modules/services/monitoring/nagios.nix
> @@ -149,9 +145,11 @@ in
>        description = "Nagios user ";
>        uid         = config.ids.uids.nagios;
>        home        = nagiosState;
> -      createHome  = true;
> +      group       = "nagios";
>      };
>  
> +    users.groups.nagios = { };

@peterhoeg While some modules need a gid/uid which will be the same across machines I'm not sure that `nagios` requires this. I can't think of a case where this would be required... but if anyone else can please speak up.
