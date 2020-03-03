From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 22:53:09 +0000
Message-ID: <80812.rc387343795@nixpkgs.nixlore.dev>
In-Reply-To: <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r387343795
X-GitHub-Login: erikarvstedt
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

Please reverse the order. Same in `default.nix`.
