From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znapzend service: Added options for logging and nodestroy
Date: Sun, 21 May 2017 12:35:39 +0000
Message-ID: <25960.rc117631667@nixpkgs.nixlore.dev>
In-Reply-To: <25960.patch.d6fc8b729b5e@nixpkgs.nixlore.dev>
References: <25960@nixpkgs.nixlore.dev> <25960.patch.d6fc8b729b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25960#discussion_r117631667
X-GitHub-Login: fpletz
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

```
$ znapzend --logto=
Option logto requires an argument
```

This option should have a sensible default or appended optianlly like noDestroy.
