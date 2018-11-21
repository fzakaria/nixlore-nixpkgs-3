From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docutils: fix python3 build
Date: Wed, 21 Nov 2018 21:25:17 +0000
Message-ID: <50886.rc235543055@nixpkgs.nixlore.dev>
In-Reply-To: <50886.patch.db900da8d898@nixpkgs.nixlore.dev>
References: <50886@nixpkgs.nixlore.dev> <50886.patch.db900da8d898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50886#discussion_r235543055
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
> @@ -14,17 +15,17 @@ buildPythonPackage rec {
>      sha256 = "0x22fs3pdmr42kvz6c654756wja305qv6cx1zbhwlagvxgr4xrji";
>    };
>  
> -  checkPhase = if isPy3k then ''
> -    ${python.interpreter} test3/alltests.py
> -  '' else ''
> -    ${python.interpreter} test/alltests.py
> +  checkInputs = [ glibcLocales ];

glibcLocales is a linux only dependency, just setting LANG should be enough to fix the issue mentioned above.
