From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: Review installation upgrade warning wording
Date: Fri, 10 Apr 2020 23:06:58 +0000
Message-ID: <84849.rc406977283@nixpkgs.nixlore.dev>
In-Reply-To: <84849.rc406475175@nixpkgs.nixlore.dev>
References: <84849@nixpkgs.nixlore.dev> <84849.rc406475175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84849#discussion_r406977283
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -322,12 +322,21 @@ in {
>            Please migrate your configuration to config.services.nextcloud.poolSettings.
>          '')
>          ++ (optional (versionOlder cfg.package.version "18") ''
> +          A legacy Nextcloud install (from before NixOS 20.03) may be installed.

What I'm thinking here is that the fault lies in **our setup** of Nextcloud, not in Nextcloud being of an older version.
