From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.14 -> 2.0.15 using buildGoModule
Date: Sun, 17 Mar 2019 18:32:35 +0000
Message-ID: <57813.rc266252741@nixpkgs.nixlore.dev>
In-Reply-To: <57813.rc266252125@nixpkgs.nixlore.dev>
References: <57813@nixpkgs.nixlore.dev> <57813.rc266252125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57813#discussion_r266252741
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
> @@ -1,28 +1,26 @@
> [...]
> -  goDeps = ./deps.nix;
> +  modSha256 = "1i3xzl6kkpl4v1229rhg61j1952qxzbhav7fb2hv85903rkz51x1";
>  
>    doCheck = true;
>  
>    buildFlagsArray = ''
> -    -ldflags=-X ${goPackagePath}/version.Version=${version}
> +    -ldflags=-X miniflux.app/version.Version=${version}

I just noticed that it does match the previous goPackagePath. Please double check on your end as I'm afk. The rest of the PR looks good.
