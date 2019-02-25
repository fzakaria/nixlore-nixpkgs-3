From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ignore: init at v0.2.0
Date: Mon, 25 Feb 2019 14:48:02 +0000
Message-ID: <56248.rc259856904@nixpkgs.nixlore.dev>
In-Reply-To: <56248.rc259584881@nixpkgs.nixlore.dev>
References: <56248@nixpkgs.nixlore.dev> <56248.rc259584881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56248#discussion_r259856904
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

There seems to be no hard rule for that. Currently, the majority of git-related packages is only accessible via `gitAndTools` and installed like you mentioned. However,

- some are inherited on the top-level in `all-packages.nix`
- one is aliased in `aliases.nix` - which is wrong IMO as we use aliases mostly for older, deprecated names, not as convenience shortcuts

My recommendation is to avoid duplication and only put your package in `gitAndTools`.
