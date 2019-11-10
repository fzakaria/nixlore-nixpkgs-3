From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Sun, 10 Nov 2019 11:00:33 +0000
Message-ID: <73151.rc344485208@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc344482451@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc344482451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r344485208
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -14,8 +14,9 @@ let
>      });
>  
>    isPhp73 = pkgs.lib.versionAtLeast php.version "7.3";
> +  isPhp74 = pkgs.lib.versionAtLeast php.version "7.4";
>  
> -  apcu = buildPecl {
> +  apcu = assert !isPhp74; buildPecl {

Updated package to 5.1.18 version.
