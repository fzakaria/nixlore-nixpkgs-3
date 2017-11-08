From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Wed, 08 Nov 2017 15:40:01 +0000
Message-ID: <31358.rc149705635@nixpkgs.nixlore.dev>
In-Reply-To: <31358.rc149648792@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.rc149648792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r149705635
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -247,8 +247,7 @@ in {
>        };
>  
>        databasePassword = mkOption {
> -        type = types.str;
> -        default = "";
> +        type = types.path;

Actually, I suppose the configuration is stored, but it doesn't matter, since the path, not the contents is what's made world-readable. At best you can now see *where* the secret is stored, but it should still be secure (if permissions are correct.)
