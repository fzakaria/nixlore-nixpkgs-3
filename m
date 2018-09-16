From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gotools etc. update, remove goimports
Date: Sun, 16 Sep 2018 21:08:37 +0000
Message-ID: <46752.rc217927931@nixpkgs.nixlore.dev>
In-Reply-To: <46752.patch.d3f49bf5d852@nixpkgs.nixlore.dev>
References: <46752@nixpkgs.nixlore.dev> <46752.patch.d3f49bf5d852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46752#discussion_r217927931
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14488,7 +14488,7 @@ with pkgs;
>  
>    godef = callPackage ../development/tools/godef { };
>  
> -  goimports = callPackage ../development/tools/goimports { };
> +  goimports = callPackage ../development/tools/gotools { }; # alias for backwards compatibility, added on 2018/09/16

why not `goimports = gotools` or even better `pkgs/top-level/aliases.nix`
