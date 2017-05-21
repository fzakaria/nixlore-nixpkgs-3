From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znapzend service: Added options for logging and nodestroy
Date: Sun, 21 May 2017 13:35:17 +0000
Message-ID: <25960.rc117632831@nixpkgs.nixlore.dev>
In-Reply-To: <25960.rc117632795@nixpkgs.nixlore.dev>
References: <25960@nixpkgs.nixlore.dev> <25960.rc117632795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25960#discussion_r117632831
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -24,8 +44,9 @@ in
>          path = with pkgs; [ zfs mbuffer openssh ];
>  
>          serviceConfig = {
> -          ExecStart = "${pkgs.znapzend}/bin/znapzend";
> +          ExecStart = "${pkgs.znapzend}/bin/znapzend --logto=${cfg.logTo} --loglevel=${cfg.logLevel} ${optionalString cfg.noDestroy "--nodestroy"}";
>            ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +          #Restart = "on-failure";

Accident, fixed in the [next commit](https://github.com/NixOS/nixpkgs/pull/25960/commits/c0ee81fcd25c0391cd129e4b33c3ca47104b9cf7)
