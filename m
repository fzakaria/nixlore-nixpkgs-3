From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Tue, 14 Aug 2018 23:51:39 +0000
Message-ID: <45015.rc210138752@nixpkgs.nixlore.dev>
In-Reply-To: <45015.rc210087386@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev> <45015.rc210087386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#discussion_r210138752
X-GitHub-Login: jbaum98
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

No this is the opposite: it's testing against the installed binary even though the tests want to test against the built binary. Even though the Makefile explicitly passes flags to point the tests at the built binary, Nix must be overriding them to point it at the installed binary because in general it wants everything to point there. So I think `doInstallCheck` is fine.
