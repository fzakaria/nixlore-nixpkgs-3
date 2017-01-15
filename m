From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tryton: init 4.2.1
Date: Sun, 15 Jan 2017 00:27:45 +0000
Message-ID: <21899.rc96127423@nixpkgs.nixlore.dev>
In-Reply-To: <21899.r16705029@nixpkgs.nixlore.dev>
References: <21899@nixpkgs.nixlore.dev> <21899.r16705029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21899#discussion_r96127423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31936,6 +31936,38 @@ EOF
>      };
>    };
>  
> +  tryton = buildPythonApplication rec {
> +    name = "tryton-${version}";
> +    version = "4.2.1";
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/58/bc/89419765f262dc772a0a448fe3633dd64b1ad08d185b068910ba70944c0f/tryton-4.2.1.tar.gz";

please use `mirror://` here: `mirror://pypi/t/tryton/${name}.tar.gz`
