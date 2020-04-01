From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 17:02:40 +0000
Message-ID: <83896.rc401770457@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401759425@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401759425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401770457
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -478,50 +513,6 @@ let
>      };
>    };
>  
> -  pinba = if isPhp73 then pinba73 else pinba7;
> -
> -  pinba7 = assert !isPhp73; buildPecl {

I got rid of all uses in `php-packages.nix` by replacing them with `meta.broken` or, in the case of `pinba` and `pthreads`, removing them. A `disabled` param would be nice, though :)
