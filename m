From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Wed, 03 Jan 2018 09:05:44 +0000
Message-ID: <31180.rc159380992@nixpkgs.nixlore.dev>
In-Reply-To: <31180.r86317748@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev> <31180.r86317748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r159380992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16457,6 +16457,11 @@ with pkgs;
>  
>    pythonmagick = callPackage ../applications/graphics/PythonMagick { };
>  
> +  python-language-server = callPackage ../servers/python-language-server {

You can use `python3Packages.callPackage`, which will make the python attribute set available automatically.
