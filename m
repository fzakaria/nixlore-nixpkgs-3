From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend service: fix reload
Date: Wed, 19 Apr 2017 12:00:07 +0000
Message-ID: <25009.rc112182173@nixpkgs.nixlore.dev>
In-Reply-To: <25009.patch.8174b447a2a4@nixpkgs.nixlore.dev>
References: <25009@nixpkgs.nixlore.dev> <25009.patch.8174b447a2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25009#discussion_r112182173
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -20,15 +20,12 @@ in
> [...]
> -          exec znapzend
> -        '';
> -
> -        reload = ''
> -          ${pkgs.coreutils}/bin/kill -HUP $MAINPID
> -        '';
> +        serviceConfig = {
> +          ExecStart = "${pkgs.znapzend}/bin/znapzend";

The script attribute was unnecessary here.
