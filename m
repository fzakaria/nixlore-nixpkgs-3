From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 26 Feb 2020 21:37:39 +0000
Message-ID: <80169.rc384781648@nixpkgs.nixlore.dev>
In-Reply-To: <80169.rc384765386@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev> <80169.rc384765386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#discussion_r384781648
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -25,7 +25,7 @@ sub showHelp {
>         nixos-container create <container-name>
>           [--nixos-path <path>]
>           [--system-path <path>]
> -         [--config <string>]
> +         [--config <string>]  -- config without outer braces, for example 'services.nginx.enable = true;'

it's fine to duplicate it here. The hands-on `--help` is too scarce.
