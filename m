From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Wed, 22 Apr 2020 21:13:48 +0000
Message-ID: <85810.rc413337267@nixpkgs.nixlore.dev>
In-Reply-To: <85810.r398593305@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.r398593305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r413337267
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.1.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0s4nr3jrm7665qyd04j3rxij0a58dwrfvc0sn05c7c5zwr0x155s";
> +  };
> +
> +  buildInputs = with python3Packages; [ pysha3 ];

python packages are added to propagatedBuildInputs
```suggestion
  propagatedBuildInputs = [ pysha3 ];
```
