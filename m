From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 03:40:27 +0000
Message-ID: <87702.rc424154981@nixpkgs.nixlore.dev>
In-Reply-To: <87702.patch.fe07adef7f4a@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev> <87702.patch.fe07adef7f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#discussion_r424154981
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

Not actually a `cron` job (anymore). So you mind fixing while you're in here?
