From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.2.1 -> 4.15.1
Date: Fri, 15 Nov 2019 09:51:34 +0000
Message-ID: <72956.rc346740084@nixpkgs.nixlore.dev>
In-Reply-To: <72956.rc344454653@nixpkgs.nixlore.dev>
References: <72956@nixpkgs.nixlore.dev> <72956.rc344454653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72956#discussion_r346740084
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18,7 +18,7 @@ let
>    packages = ( self:
>  
>  let
> -  inherit (python.passthru) isPy27 isPy33 isPy34 isPy35 isPy36 isPy37 isPy38 isPy3k isPyPy pythonAtLeast pythonOlder;
> +  inherit (python.passthru) isPy27 isPy2 isPy33 isPy34 isPy35 isPy36 isPy37 isPy38 isPy3k isPyPy pythonAtLeast pythonOlder;

Hmm.
- `!isPy3k` is technically wrong when we want to express that it only works in Python 2.x and will break when Python 4 is released
- `Py3k` is not wrongly named, it [was](https://www.python.org/dev/peps/pep-3000/#naming)/is a name used for [Python 3](https://docs.python.org/3/whatsnew/3.0.html)

But yeah, if we've migrated away from it already, I'll do that here, too.
