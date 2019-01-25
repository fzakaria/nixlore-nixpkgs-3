From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.11.1 -> 1.14.2
Date: Fri, 25 Jan 2019 08:01:43 +0000
Message-ID: <53465.rc250893650@nixpkgs.nixlore.dev>
In-Reply-To: <53465.rc250764577@nixpkgs.nixlore.dev>
References: <53465@nixpkgs.nixlore.dev> <53465.rc250764577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53465#discussion_r250893650
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/pre-commit/default.nix b/pkgs/applications/version-management/git-and-tools/pre-commit/default.nix
> @@ -17,7 +18,8 @@ with python3Packages; buildPythonApplication rec {
>      six
>      toml
>      virtualenv
> -  ];
> +    importlib-metadata
> +  ] ++ stdenv.lib.optionals (pythonOlder "3.7") [ importlib-resources ];

I'm not sure exactly what you mean by that, for what versions of python?
