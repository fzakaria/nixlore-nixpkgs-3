From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xdis: 4.0.1 -> 4.0.3
Date: Wed, 21 Aug 2019 11:58:46 +0000
Message-ID: <67133.rc316144521@nixpkgs.nixlore.dev>
In-Reply-To: <67133.patch.061b65489f24@nixpkgs.nixlore.dev>
References: <67133@nixpkgs.nixlore.dev> <67133.patch.061b65489f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67133#discussion_r316144521
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -1,28 +1,35 @@
> [...]
> +  ];
> +
>    checkInputs = [ pytest ];
>    propagatedBuildInputs = [ six click ];
>  
>    checkPhase = ''
> -    make check
> +    pytest

Why did you change this ?

According to https://github.com/rocky/python-xdis/blob/master/README.rst#testing `make check` seems to be the recommended way to execute the tests. I think we should prefer to do what is advised by upstream, unless there is a rational not too do so.
