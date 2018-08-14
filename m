From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Tue, 14 Aug 2018 22:13:58 +0000
Message-ID: <45015.rc210121292@nixpkgs.nixlore.dev>
In-Reply-To: <45015.rc210087386@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev> <45015.rc210087386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#discussion_r210121292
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

But this doesn't either: It still checks the built binary, not the installed one.

If a package has proper install checks and we someday default `doInstallCheck = true`, they wouldn't be executed in this case. Also it requires a bunch of manual changes.
