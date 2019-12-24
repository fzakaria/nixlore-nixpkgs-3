From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbfs, nixos/keybase, nixos/kbfs: fix KBFS, add enableRedirector option
Date: Tue, 24 Dec 2019 06:55:32 +0000
Message-ID: <75922.rc361082721@nixpkgs.nixlore.dev>
In-Reply-To: <75922.rc359760996@nixpkgs.nixlore.dev>
References: <75922@nixpkgs.nixlore.dev> <75922.rc359760996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75922#discussion_r361082721
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
> @@ -24,13 +24,24 @@ in {
> [...]
> +    # Upstream: https://github.com/keybase/client/blob/master/packaging/linux/systemd/keybase.service
>      systemd.user.services.keybase = {
>        description = "Keybase service";
>        unitConfig.ConditionUser = "!@system";
> +      environment.KEYBASE_SERVICE_TYPE = "systemd";
> +
> +      script = ''
> +        ${pkgs.keybase}/bin/keybase --use-default-log-file --debug service

:heavy_check_mark:
