From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Tue, 26 May 2020 10:58:27 +0000
Message-ID: <88456.rc430327851@nixpkgs.nixlore.dev>
In-Reply-To: <88456@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#discussion_r430327851
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2406,7 +2406,7 @@ in {
>  
>    pkginfo = callPackage ../development/python-modules/pkginfo { };
>  
> -  pre-commit = callPackage ../development/python-modules/pre-commit { };
> +  pre-commit = disabledIf isPy27 (callPackage ../development/python-modules/pre-commit { });

Not sure if this right thing to do, the top comment in this file states that python cli utils don't belong to that file, so I think we should remove this line.
