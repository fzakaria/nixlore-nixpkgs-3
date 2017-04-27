From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement aria2 service for controlling a daemon via rpc.
Date: Thu, 27 Apr 2017 12:40:55 +0000
Message-ID: <25181.rc113684742@nixpkgs.nixlore.dev>
In-Reply-To: <25181.patch.31c4498a471f@nixpkgs.nixlore.dev>
References: <25181@nixpkgs.nixlore.dev> <25181.patch.31c4498a471f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25181#discussion_r113684742
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +      serviceConfig = {
> +        Restart = "on-abort";
> +        ExecStart = "${pkgs.aria2}/bin/aria2c --enable-rpc --conf-path=${settingsDir}/aria2.conf ${config.services.aria2.extraArguments} --save-session=${sessionFile}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        User = "aria2";
> +        Group = "aria2";
> +				PermissionsStartOnly = true;

Indentation level.
