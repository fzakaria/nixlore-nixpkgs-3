From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 06 Feb 2020 17:32:28 +0000
Message-ID: <68897.rc375978517@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.fb051f0dece7@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.fb051f0dece7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r375978517
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -22,13 +22,27 @@
> [...]
>         nixos-container destroy <container-name>
>         nixos-container start <container-name>
>         nixos-container stop <container-name>
>         nixos-container terminate <container-name>
>         nixos-container status <container-name>
> -       nixos-container update <container-name> [--config <string>] [--config-file <path>]
> +       nixos-container update <container-name>
> +         [--config <string>]

this makes it harder to see that these arguments belong to `nixos-container --update`
