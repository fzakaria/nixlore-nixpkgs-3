From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.2 -> 1.6.3
Date: Thu, 15 Mar 2018 02:16:20 +0000
Message-ID: <36865.rc174661065@nixpkgs.nixlore.dev>
In-Reply-To: <36865.rc173865308@nixpkgs.nixlore.dev>
References: <36865@nixpkgs.nixlore.dev> <36865.rc173865308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36865#discussion_r174661065
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -196,15 +195,14 @@ in
> [...]
>          RuntimeDirectory = "mosquitto";
>          WorkingDirectory = cfg.dataDir;
>          Restart = "on-failure";
> -        ExecStart = "${pkgs.mosquitto}/bin/mosquitto -c ${mosquittoConf} -d";
> +        ExecStart = "${pkgs.mosquitto}/bin/mosquitto -c ${mosquittoConf}";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> -        PIDFile = "/run/mosquitto/pid";
> +        PrivateTmp = true;

I don't know if it does put anything there but it's one of those "just to be on the safe side" things. In any case, with ```DynamicUser = true;``` this is set anyway.
