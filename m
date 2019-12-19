From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbfs, nixos/keybase, nixos/kbfs: fix KBFS, add enableRedirector option
Date: Thu, 19 Dec 2019 09:27:14 +0000
Message-ID: <75922.rc359760996@nixpkgs.nixlore.dev>
In-Reply-To: <75922.patch.b4bacff13f02@nixpkgs.nixlore.dev>
References: <75922@nixpkgs.nixlore.dev> <75922.patch.b4bacff13f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75922#discussion_r359760996
X-GitHub-Login: rvolosatovs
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

`--debug` seems unnecessary, but I guess since upstream does that it should be fine
