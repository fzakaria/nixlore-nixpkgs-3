From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Wed, 15 Aug 2018 09:17:29 +0000
Message-ID: <45015.rc210213585@nixpkgs.nixlore.dev>
In-Reply-To: <45015.rc210087386@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev> <45015.rc210087386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#discussion_r210213585
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
> @@ -63,14 +63,18 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  doCheck = true;
> +  enableParallelBuilding = true;
> +
> +  # needed for darwin
> +  doInstallCheck = true;
> +  installCheckTarget = "check";

Did you test that by removing the build results before running the tests? I would be surprised if nix did anything behind the scenes to make it use the installed binary. I would think that the built binary just looks for the installed library.

Anyways, thanks for adding support! Although I don't entirely like the `InstallCheck` result, I think with the comment it is a worthy tradeoff for darwin support.
