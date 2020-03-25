From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Introduce nix.buildLocation option
Date: Wed, 25 Mar 2020 09:23:44 +0000
Message-ID: <83166.rc397709641@nixpkgs.nixlore.dev>
In-Reply-To: <83166.patch.5291925fd248@nixpkgs.nixlore.dev>
References: <83166@nixpkgs.nixlore.dev> <83166.patch.5291925fd248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83166#discussion_r397709641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -428,6 +441,12 @@ in
>              LimitNOFILE = 4096;
>            };
>  
> +        preStart = ''
> +          # ignore error and continue with error message. Path can be manually created to recovery.
> +          # otherwise user wouldn't be able fix path and rebuild.
> +          mkdir -p ${cfg.buildLocation} || echo "nix-daemon pre-start: can not create ${cfg.buildLocation}" >&2

systemd-tmpfiles might be a better solution here.
