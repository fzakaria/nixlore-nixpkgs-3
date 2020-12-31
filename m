From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 05:26:54 +0000
Message-ID: <85827.rc550400361@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550397741@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550397741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550400361
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +    patches = oilPatches;
> +
> +    buildInputs = [ readline cmark py-yajl makeWrapper ];
> +
> +    nativeBuildInputs = [ re2c file ];
> +
> +    # runtime deps
> +    propagatedBuildInputs = with python27.pkgs; [ python27 six typing ];

AFAIK, considering the complexity of this package you probably want to inject three parameters in the function input:

- `buildPythonApplication`
- `buildPythonPackage`
- `python27Packages`

And use them accordingly (in this case you would use `with python27Packages; [ six typing ]`. Also, I am not sure why you need to propagate `python27` here.
