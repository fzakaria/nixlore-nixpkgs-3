From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Thu, 29 Mar 2018 19:53:05 +0000
Message-ID: <38028.rc178164296@nixpkgs.nixlore.dev>
In-Reply-To: <38028.rc178158401@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev> <38028.rc178158401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#discussion_r178164296
X-GitHub-Login: jtojnar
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

Why would not it be possible? Is not that just newScope?
