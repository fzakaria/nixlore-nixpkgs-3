From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Tue, 18 Feb 2020 01:27:45 +0000
Message-ID: <71166.rc380416185@nixpkgs.nixlore.dev>
In-Reply-To: <71166.patch.a1d215635084@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.patch.a1d215635084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r380416185
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5232,6 +5232,8 @@ in {
>  
>    twisted = callPackage ../development/python-modules/twisted { };
>  
> +  twitch-python = disabledIf (! pythonAtLeast "3.7") (callPackage ../development/python-modules/twitch-python { });

move into expression please
```suggestion
  twitch-python = disabledIf (! pythonAtLeast "3.7") (callPackage ../development/python-modules/twitch-python { });
```
