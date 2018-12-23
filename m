From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaxmlparser: fix build
Date: Sun, 23 Dec 2018 22:14:40 +0000
Message-ID: <52742.rc243777348@nixpkgs.nixlore.dev>
In-Reply-To: <52742.patch.30c6234e1549@nixpkgs.nixlore.dev>
References: <52742@nixpkgs.nixlore.dev> <52742.patch.30c6234e1549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52742#discussion_r243777348
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyaxmlparser/default.nix b/pkgs/development/python-modules/pyaxmlparser/default.nix
> @@ -1,16 +1,31 @@
> [...]
> +    owner = "appknox";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0jfjhxc6b57npsidknxmhj1x813scg47aaw90ybyr90fpdz5rlwk";
>    };
>  
> +  # runtime fails with `TypeError: AXMLParser object is not an iterator`
> +  disabled = !isPy3k;

The project page also states that this is a python3 project: https://github.com/appknox/pyaxmlparser
