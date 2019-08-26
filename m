From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Mon, 26 Aug 2019 09:46:13 +0000
Message-ID: <66274.rc317531619@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc317411505@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc317411505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r317531619
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -613,7 +778,8 @@ in {
>      };
>  
>      systemd.services.gitlab = {
> -      after = [ "gitlab-workhorse.service" "gitaly.service" "network.target" "postgresql.service" "redis.service" ];
> +      after = [ "gitlab-workhorse.service" "gitaly.service" "network.target" "postgresql.service" "redis.service" "keys.target" ];
> +      wants = [ "keys.target" ];

Good to know. Thanks!
