From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] More closure size improvements for NixOS 19.09
Date: Mon, 30 Sep 2019 10:37:56 +0000
Message-ID: <70025.rc329512333@nixpkgs.nixlore.dev>
In-Reply-To: <70025.rc329372429@nixpkgs.nixlore.dev>
References: <70025@nixpkgs.nixlore.dev> <70025.rc329372429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70025#discussion_r329512333
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
> @@ -17,6 +17,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0hlxakpyjg4q9hp7yp3har1n78341b4knwyll28hn48vykg28pza";
>    };
>  
> +  outputs = [ "out" "dev" ];

I wasn't aware of that pull request, thanks! I will backport that instead, as I prefer not to diverge from master.
