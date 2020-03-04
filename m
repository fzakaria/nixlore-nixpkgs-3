From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Wed, 04 Mar 2020 07:48:15 +0000
Message-ID: <80812.rc387495333@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc387343795@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc387343795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r387495333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2463,37 +2463,11 @@ in
> [...]
> -    enableNetworkManager = true;
> -    enableHh2serialGps = true;
> -    enableL2tp = true;
> -    enableIospm = true;
> -    enableTist = true;
> -  };
> +  inherit (callPackage ../tools/networking/connman {})
> +    connmanFull

:+1:.
