From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Tue, 18 Feb 2020 21:15:48 +0000
Message-ID: <71166.rc380939260@nixpkgs.nixlore.dev>
In-Reply-To: <71166.rc380416126@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.rc380416126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r380939260
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1213,7 +1213,7 @@ in {
>  
>    rq = callPackage ../development/python-modules/rq { };
>  
> -  rx = callPackage ../development/python-modules/rx { };
> +  rx = disabledIf (! pythonAtLeast "3.6") (callPackage ../development/python-modules/rx { });

Will do. I followed the convention set by other packages, such as docker-py, opencv, and meson, but I didn't see that many more packages use `disabled = ...;` instead.
