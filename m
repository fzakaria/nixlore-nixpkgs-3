From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 13:39:27 +0000
Message-ID: <67233.rc317358001@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353914@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317358001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16951,6 +16951,8 @@ in
>  
>    starship = callPackage ../tools/misc/starship { };
>  
> +  stig = callPackage ../applications/networking/p2p/stig { python = python3; };

The following is my response to both this and your [first comment](https://github.com/NixOS/nixpkgs/pull/67233/files/e1de8a6aaa368f5e6ab79202d31f1f93191a1096#r317353800):

TBH, with all due respect, the whole Python2/3 issue isn't handled very good IMO in Nixpkgs. Python2 is going to retire in 1/1/2020 (!) and no body is writing anything new in it and every active software that uses it usually strives to rewrite their apps in Python 3. Python 3 is also the default Python version on many other distributions (when they refer to `python`).

Therefor, my opinion is that we should use the `python` argument in the packages' expressions and use `python = python3` in the `callPackage` statements in `pkgs/top-level/` files. I think that in the hopefully near future, when we'll finally remove python2 or at least make `python` refer to `python3` and not `python2`, we'll be able to easily iterate over only the `top-level` expressions and thus everything will be a little bit more consistent.
