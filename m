From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Tue, 04 Dec 2018 11:10:23 +0000
Message-ID: <47747.rc238618744@nixpkgs.nixlore.dev>
In-Reply-To: <47747.rc236881580@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.rc236881580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r238618744
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -169,8 +187,37 @@ in {
> [...]
> +      after = [ databaseService ];
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = user;
> +        UMask = "0007";
> +        # TODO: might get renamed to MATOMO_USER_PATH in future versions
> +        Environment = "PIWIK_USER_PATH=${dataDir}";

Much nicer, did not know of that, thanks for teaching.
