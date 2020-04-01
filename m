From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 16:46:37 +0000
Message-ID: <83896.rc401759425@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.8d2e5d5cd603@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.8d2e5d5cd603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401759425
X-GitHub-Login: Ma27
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

Are we still using this approach somewhere to ensure that an extension is only built against supported PHP versions? If yes, we can probably do some sort of `disabled = <cond>` (as it's done in python packages) IMHO.
