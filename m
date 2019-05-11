From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xss-lock: improve locker options passing
Date: Sat, 11 May 2019 17:29:32 +0000
Message-ID: <61311.rc283104954@nixpkgs.nixlore.dev>
In-Reply-To: <61311.patch.775146165d01@nixpkgs.nixlore.dev>
References: <61311@nixpkgs.nixlore.dev> <61311.patch.775146165d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61311#discussion_r283104954
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
> @@ -8,20 +8,37 @@ in
> [...]
>        partOf = [ "graphical-session.target" ];
> -      serviceConfig.ExecStart = "${pkgs.xss-lock}/bin/xss-lock ${cfg.lockerCommand}";
> +      serviceConfig.ExecStart = with lib;
> +        strings.concatStringsSep " " ([
> +            "${pkgs.xss-lock}/bin/xss-lock"
> +          ] ++ cfg.extraOptions ++ [
> +            "--"
> +            "cfg.lockerCommand"

I guess you didn't mean to quote this :)
