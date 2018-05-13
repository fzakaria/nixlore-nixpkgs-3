From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel: config: fix DEBUG_INFO setting
Date: Sun, 13 May 2018 04:35:56 +0000
Message-ID: <40419.rc187788747@nixpkgs.nixlore.dev>
In-Reply-To: <40419.patch.5f10257d00ae@nixpkgs.nixlore.dev>
References: <40419@nixpkgs.nixlore.dev> <40419.patch.5f10257d00ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40419#discussion_r187788747
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -37,7 +37,12 @@ with stdenv.lib;
>    DEBUG_STACKOVERFLOW n
>    SCHEDSTATS n
>    DETECT_HUNG_TASK y
> -  DEBUG_INFO n # Not until we implement a separate debug output
> +
> +  ${if (features.debug or false) then ''

OOC, why the `features.debug or false`; isn't the `or false` unnecessary?
