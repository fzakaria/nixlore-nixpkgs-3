From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] restya-board: further fix for functionality
Date: Tue, 24 Dec 2019 04:03:42 +0000
Message-ID: <76315.rc361058946@nixpkgs.nixlore.dev>
In-Reply-To: <76315.rc361039320@nixpkgs.nixlore.dev>
References: <76315@nixpkgs.nixlore.dev> <76315.rc361039320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76315#discussion_r361058946
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/restya-board.nix b/nixos/modules/services/web-apps/restya-board.nix
> @@ -305,9 +305,9 @@ in
>          mkdir -m 0750 -p "${cfg.dataDir}/client/img"
>          cp -r "${pkgs.restya-board}/media/"* "${cfg.dataDir}/media"
>          cp -r "${pkgs.restya-board}/client/img/"* "${cfg.dataDir}/client/img"
> -        chown "${cfg.user}"."${cfg.group}" "${cfg.dataDir}"
> -        chown -R "${cfg.user}"."${cfg.group}" "${cfg.dataDir}/media"
> -        chown -R "${cfg.user}"."${cfg.group}" "${cfg.dataDir}/client/img"
> +        chown "${cfg.user}":"${cfg.group}" "${cfg.dataDir}"

I don't really know where `.` comes from, but `:` is the only correct syntax as stated by the manpage.
