From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 00:32:36 +0000
Message-ID: <51080.rc236901424@nixpkgs.nixlore.dev>
In-Reply-To: <51080.patch.0e3c1e7801e8@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.patch.0e3c1e7801e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r236901424
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astunparse/default.nix b/pkgs/development/python-modules/astunparse/default.nix
> @@ -1,14 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ six wheel ];
> +
> +  # tests not included with pypi release
> +  doCheck = false;
> +
>    meta = with stdenv.lib; {
>      description = "This is a factored out version of unparse found in the Python source distribution";

```suggestion
    description = "This is a factored out version of unparse found in the Python source distribution";
    homepage = https://github.com/simonpercivall/astunparse;
```
There's a homepage.
