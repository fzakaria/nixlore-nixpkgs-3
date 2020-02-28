From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Fri, 28 Feb 2020 06:54:21 +0000
Message-ID: <81207.rc385533676@nixpkgs.nixlore.dev>
In-Reply-To: <81207.patch.276bfbc17e88@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev> <81207.patch.276bfbc17e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#discussion_r385533676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -42,18 +44,19 @@ python27Packages.buildPythonApplication rec  {
> [...]
>      pygobject3
>      pyinotify
> -    pysqlite
>      python-Levenshtein
>      pyxdg
>      websocket_client
> +    librsvg
>    ];

I believe `librsvg` should be in `buildInputs` because it's not a python dependency.

I also believe you're missing the following dependencies
* `mypy_extensions` https://github.com/Ulauncher/Ulauncher/blob/5.6.1/requirements.txt#L6
* it claims `websocket_client` https://github.com/Ulauncher/Ulauncher/blob/5.6.1/docs/extensions/libs.rst
