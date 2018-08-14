From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] givaro: Add darwin support
Date: Tue, 14 Aug 2018 20:07:27 +0000
Message-ID: <45001.rc210086304@nixpkgs.nixlore.dev>
In-Reply-To: <45001.rc210061017@nixpkgs.nixlore.dev>
References: <45001@nixpkgs.nixlore.dev> <45001.rc210061017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45001#discussion_r210086304
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/givaro/default.nix b/pkgs/development/libraries/givaro/default.nix
> @@ -28,12 +32,16 @@ stdenv.mkDerivation rec {
>      "--disable-fma"
>      "--disable-fma4"
>    ];
> -  doCheck = true;
> +
> +  # needed for darwin
> +  doInstallCheck = true;
> +  installCheckTarget = "check";

Please add that explanation to the comment instead of "needed for darwin". Also explicitly set `doCheck = false` to make the intention clear and be safe if the default changes.
