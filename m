From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 16:15:50 +0000
Message-ID: <65397.rc309782545@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309782545
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +        umask 0077
> +        mkdir -p ${dataDir}/etc
> +        mkdir -p ${dataDir}/spool
> +        mkdir -p ${dataDir}/list_data
> +        mkdir -p ${dataDir}/arc
> +        mkdir -p ${dataDir}/bounce
> +
> +        cp -f ${mainConfig} ${dataDir}/etc/sympa.conf

You should create these directories and link this file with the more declarative `systemd.tmpfiles` instead (which contrary to its name is used for more than just temporary files). Same for other `mkdir`'s, `touch`'s and `chmod`'s in this script.
