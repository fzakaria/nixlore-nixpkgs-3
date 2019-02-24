From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ignore: init at v0.2.0
Date: Sun, 24 Feb 2019 16:22:21 +0000
Message-ID: <56248.rc259628537@nixpkgs.nixlore.dev>
In-Reply-To: <56248.rc259584881@nixpkgs.nixlore.dev>
References: <56248@nixpkgs.nixlore.dev> <56248.rc259584881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56248#discussion_r259628537
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -723,6 +723,8 @@ in
>  
>    git-fire = callPackage ../tools/misc/git-fire { };
>  
> +  git-ignore = callPackage ../tools/misc/git-ignore { };

I would suggest to put it under `applications/version-management/git-and-tools` and include it in `applications/version-management/git-and-tools/default.nix` instead of `all-packages.nix`. That's where most git-related tools are.
