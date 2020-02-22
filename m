From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeatmydata: fix launcher script - find shell library properly
Date: Sat, 22 Feb 2020 13:55:04 +0000
Message-ID: <80784.rc382914278@nixpkgs.nixlore.dev>
In-Reply-To: <80784.patch.4e9b94836fb3@nixpkgs.nixlore.dev>
References: <80784@nixpkgs.nixlore.dev> <80784.patch.4e9b94836fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80784#discussion_r382914278
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libeatmydata/default.nix b/pkgs/development/libraries/libeatmydata/default.nix
> @@ -2,17 +2,18 @@
> [...]
> +
>    src = fetchurl {
>      url = "https://www.flamingspork.com/projects/libeatmydata/${name}.tar.gz";
>      sha256 = "1pd8sc73cgc41ldsvq6g8ics1m5k8gdcb91as9yg8z5jnrld1lmx";
>    };
>  
> -  buildInputs = [ makeWrapper ];
> +  buildInputs = [ ];

You don’t need this line if it’s empty.
