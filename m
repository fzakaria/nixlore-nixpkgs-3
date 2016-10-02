From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EditorConfig: init at 0.12.0
Date: Sun, 02 Oct 2016 15:36:31 +0000
Message-ID: <19163.rc81471968@nixpkgs.nixlore.dev>
In-Reply-To: <19163.patch.707dca0e0e30@nixpkgs.nixlore.dev>
References: <19163@nixpkgs.nixlore.dev> <19163.patch.707dca0e0e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19163#discussion_r81471968
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6181,6 +6181,21 @@ in modules // {
>      };
>    };
>  
> +  EditorConfig = buildPythonPackage rec {
> +    name = "EditorConfig-0.12.0";
> +
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/89/b9/29a4d312d958d298cedf0019b60168dc680f79d7ca394664dd82cf4f66a3/${name}.tar.gz";

`mirror://pypi/E/EditorConfig/${name}.tar.gz` would be preferable.
