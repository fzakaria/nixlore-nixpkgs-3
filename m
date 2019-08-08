From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Thu, 08 Aug 2019 10:12:11 +0000
Message-ID: <66274.rc311958751@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311657881@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311657881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311958751
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -613,7 +877,8 @@ in {
>      };
>  
>      systemd.services.gitlab = {
> -      after = [ "gitlab-workhorse.service" "gitaly.service" "network.target" "postgresql.service" "redis.service" ];
> +      after = [ "gitlab-workhorse.service" "gitaly.service" "network.target" "postgresql.service" "redis.service" "keys.target" ];

@lheckemann I understand but had a poor choice of wording in this case. Sorry. When I said "depends" I didn't mean it in the `systemd` sense of the word, I just meant it was listed, when though not being used. Always nice to have clear and concise code.
