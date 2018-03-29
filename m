From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Thu, 29 Mar 2018 21:04:43 +0000
Message-ID: <38028.rc178181181@nixpkgs.nixlore.dev>
In-Reply-To: <38028.rc178158401@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev> <38028.rc178158401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#discussion_r178181181
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2366,7 +2366,7 @@ with pkgs;
>  
>    freetds = callPackage ../development/libraries/freetds { };
>  
> -  frescobaldi = callPackage ../misc/frescobaldi {};
> +  frescobaldi = python3Packages.callPackage ../misc/frescobaldi {};

@dotlambda I thought the same as @jtojnar, but I'm not entirely sure as I'm not a `nixpkgs` internals expert. I'll have a look at it in the next hours and comment here when I know more :)
