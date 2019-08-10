From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Sat, 10 Aug 2019 15:39:14 +0000
Message-ID: <65706.rc312706736@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc312705232@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc312705232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r312706736
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -120,15 +120,15 @@ in
> [...]
> -        pm = dynamic
> -        pm.max_children = 32
> -        pm.start_servers = 2
> -        pm.min_spare_servers = 2
> -        pm.max_spare_servers = 4
> -        pm.max_requests = 500
> -      '';
> +      type = with types; attrsOf (oneOf [ str int bool ]);

I see, sounds good then
