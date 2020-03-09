From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.fastapi: 0.45.0 -> 0.49.0
Date: Mon, 09 Mar 2020 17:11:30 +0000
Message-ID: <81305.rc389834369@nixpkgs.nixlore.dev>
In-Reply-To: <81305.rc389242457@nixpkgs.nixlore.dev>
References: <81305@nixpkgs.nixlore.dev> <81305.rc389242457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81305#discussion_r389834369
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
> @@ -20,12 +20,20 @@
> [...]
> +
> +  version = "0.12.9";
>    disabled = isPy27;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "6bd414152d40d000ccbf6aa40ed89718b40868366a0f69fb83034f416303acef";
> +  src = fetchFromGitHub {

There was some discussion about [this here](https://github.com/NixOS/nixpkgs/pull/48633#issuecomment-432732045) and other links that I can't find now. A standard Python distribution doesn't have the test suite as part of the distribution. Ideally, Python distributions would have some standard for self testing, but they don't.
