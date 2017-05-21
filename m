From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znapzend service: Added options for logging and nodestroy
Date: Sun, 21 May 2017 13:15:06 +0000
Message-ID: <25960.rc117632461@nixpkgs.nixlore.dev>
In-Reply-To: <25960.rc117631667@nixpkgs.nixlore.dev>
References: <25960@nixpkgs.nixlore.dev> <25960.rc117631667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25960#discussion_r117632461
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -9,6 +9,26 @@ in
> [...]
> +        example = "warning";
> +        type = lib.types.enum ["debug" "info" "warning" "err" "alert"];
> +        description = "The log level when logging to file. Any of debug, info, warning, err, alert. Default in daemonized form is debug.";
> +      };
> +
> +      logTo = mkOption {
> +        type = types.str;
> +        default = "";

Thanks, I added [znapzends default](https://github.com/oetiker/znapzend/blob/cc67372c2588240a01c4c0bb10a7394045cb68df/bin/znapzend#L97-L99).
