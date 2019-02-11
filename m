From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: init at 0.7.3
Date: Mon, 11 Feb 2019 08:17:59 +0000
Message-ID: <55533.rc255406015@nixpkgs.nixlore.dev>
In-Reply-To: <55533.r201980805@nixpkgs.nixlore.dev>
References: <55533@nixpkgs.nixlore.dev> <55533.r201980805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55533#discussion_r255406015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -697,6 +697,8 @@ in
>      optgamsFile = config.gams.optgamsFile or null;
>    };
>  
> +  gita = callPackage ../applications/version-management/gita {};

I think this should be moved to `gitAndTools`, i.e. `pkgs/applications/version-management/git-and-tools/default.nix`, and the expression should be moved to `pkgs/applications/version-management/git-and-tools/gita/default.nix`.
