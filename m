From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 18:38:56 +0000
Message-ID: <87702.rc424651620@nixpkgs.nixlore.dev>
In-Reply-To: <87702.rc424154981@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev> <87702.rc424154981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#discussion_r424651620
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -5,26 +5,71 @@ with lib;
> [...]
>      services.logrotate = {
> -      enable = mkOption {
> -        type = lib.types.bool;
> -        default = false;
> -        description = ''
> -          Enable the logrotate cron job
> -        '';
> +      enable = mkEnableOption "Enable the logrotate cron job";

Sure, just a `systemd` `timer` `unit`: https://www.freedesktop.org/software/systemd/man/systemd.timer.html
I'd simply change the description to `Whether to enable the logrotate systemd service and timer`, or something along those lines.

btw `mkEnableOption` is defined as:
```
  mkEnableOption =
    # Name for the created option
    name: mkOption {
    default = false;
    example = true;
    description = "Whether to enable ${name}.";
    type = lib.types.bool;
  };
```
Hence the `"Enable` text is redundant.
