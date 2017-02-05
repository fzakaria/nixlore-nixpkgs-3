From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolor: init at 0.2.4
Date: Sun, 05 Feb 2017 12:35:49 +0000
Message-ID: <22462.rc99488180@nixpkgs.nixlore.dev>
In-Reply-To: <22462.patch.102e4eed6f82@nixpkgs.nixlore.dev>
References: <22462@nixpkgs.nixlore.dev> <22462.patch.102e4eed6f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22462#discussion_r99488180
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -152,6 +152,32 @@ in {
>      };
>    };
>  
> +  ansicolor = buildPythonPackage rec {
> +    name = "ansicolor-${version}";
> +    version = "0.2.4";
> +
> +    src = pkgs.fetchurl{

Better to replace with `fetchFromGitHub`. 

```nix
fetchFromGitHub {
  owner = "numerodix";
  repo = "ansicolor";
  rev = version;
  sha256 = "...";
}
```

Also, the package is available on pypi, so it might be preferred.
