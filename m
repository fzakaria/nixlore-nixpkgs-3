From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Mon, 22 Apr 2019 13:34:14 +0000
Message-ID: <59465.rc277291517@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276324807@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276324807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r277291517
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -0,0 +1,59 @@
> [...]
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "jellyfin") {
> +      jellyfin = {
> +        group = cfg.group;
> +        uid = config.ids.uids.jellyfin;

@Infinisil I know you have [mentioned](https://github.com/NixOS/nixpkgs/pull/56423#discussion_r263802253) [this](https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212492686) [at](https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277464076) least once or twice... Care to weigh in?
