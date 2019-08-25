From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Sun, 25 Aug 2019 19:28:39 +0000
Message-ID: <66274.rc317411505@nixpkgs.nixlore.dev>
In-Reply-To: <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r317411505
X-GitHub-Login: aanderse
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

FYI https://github.com/NixOS/nixpkgs/pull/67394
