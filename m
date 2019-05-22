From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adds nodejs_latest packages
Date: Wed, 22 May 2019 22:51:14 +0000
Message-ID: <61838.rc286718219@nixpkgs.nixlore.dev>
In-Reply-To: <61838.patch.4f0a2d5db816@nixpkgs.nixlore.dev>
References: <61838@nixpkgs.nixlore.dev> <61838.patch.4f0a2d5db816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61838#discussion_r286718219
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4185,6 +4185,10 @@ in
>      openssl = openssl_1_1;
>    };
>  
> +  # Update this when adding the newest nodejs major version!
> +  nodejs-latest = nodejs-12_x;
> +  nodejs-slim-latest = nodejs-slim-12_x;

I suggest using `nodejs_latest` and `nodejs-slim_latest`. `_` is usually used to denote that the version follows, which in this case is the "latest" one. It's also `linuxPackages_latest`.
