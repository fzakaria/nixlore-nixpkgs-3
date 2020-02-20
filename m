From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Thu, 20 Feb 2020 05:08:30 +0000
Message-ID: <71166.rc381759359@nixpkgs.nixlore.dev>
In-Reply-To: <71166.rc380416126@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.rc380416126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r381759359
X-GitHub-Login: jonringer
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

the disabledIf works anywhere, but the disabled attr is special to python packages. It's common to have interpreter specific disables, so it's more likely to be commonly used in python
