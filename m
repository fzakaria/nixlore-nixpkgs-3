From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Tue, 14 Aug 2018 20:11:23 +0000
Message-ID: <45015.rc210087386@nixpkgs.nixlore.dev>
In-Reply-To: <45015.patch.b99b7c5ef85f@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev> <45015.patch.b99b7c5ef85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#discussion_r210087386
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

Same as #45001, please make the reason clear in the comment and set `doCheck = false`. Maybe you should report the issue upstream.
