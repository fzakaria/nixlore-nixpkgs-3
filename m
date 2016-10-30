From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sun, 30 Oct 2016 19:02:14 +0000
Message-ID: <19973.rc85666500@nixpkgs.nixlore.dev>
In-Reply-To: <19973.rc85665985@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.rc85665985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85666500
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -1,67 +1,64 @@
> [...]
> -, extraConfigFlags ? []
> -, extraBuildInputs ? []
> -, patches ? [],
> - ...
> +, pkgconfig, runCommand, which, libtool, fetchpatch
> +, callPackage
> +, darwin ? null
> +, disableNpm ? false

I guess you are right - options should better describe the positive case - I went ahead and chose your `enableNpm` suggestion. Thanks :+1:
