From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.fastapi: 0.45.0 -> 0.49.0
Date: Sat, 29 Feb 2020 18:18:32 +0000
Message-ID: <81305.rc386045656@nixpkgs.nixlore.dev>
In-Reply-To: <81305.patch.f56d2cd8978c@nixpkgs.nixlore.dev>
References: <81305@nixpkgs.nixlore.dev> <81305.patch.f56d2cd8978c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81305#discussion_r386045656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
> @@ -20,12 +20,18 @@
> [...]
> +  version = "0.12.9";
>    disabled = isPy27;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "6bd414152d40d000ccbf6aa40ed89718b40868366a0f69fb83034f416303acef";
> +  src = fetchurl {
> +    url = "https://github.com/encode/starlette/archive/${version}.tar.gz";

please use fetchFromGitHub helper
```suggestion
  src = fetchFromGitHub {
    owner = "encode";
    repo = pname;
    rev = version;
```

otherwise LGTM
