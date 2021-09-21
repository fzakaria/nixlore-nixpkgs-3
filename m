From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Tue, 21 Sep 2021 06:21:37 +0000
Message-ID: <59999.rc712733633@nixpkgs.nixlore.dev>
In-Reply-To: <59999.rc646051368@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.rc646051368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r712733633
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18713,10 +18719,6 @@ in
>  
>    jflex = callPackage ../development/libraries/java/jflex { };
>  
> -  junit = callPackage ../development/libraries/java/junit { antBuild = releaseTools.antBuild; };
> -
> -  junixsocket = callPackage ../development/libraries/java/junixsocket { };

`junixsocket` depends on `junit`. `junit` has been marked as broken since 2015-09-08, i.e. 6 years ago. Nobody has submitted a patch for `junit` during the past 6 years. Any downstream who currently unbreaks `junit` will be fine vendoring it; those downstreams basically have been vendoring `junit` for the past 6 years.

This lack of need of aliases is now better explained in the message of the commit that removes them.
