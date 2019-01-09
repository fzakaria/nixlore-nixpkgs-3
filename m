From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Wed, 09 Jan 2019 13:28:37 +0000
Message-ID: <53599.rc246380848@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r246380848
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  version = "0.12.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00npb0jlimnk4r01zkhfmns4843j1hfhd388s326da5pd8n0dq7l";
> +  };
> +
> +  patches = [ ./jsonschema-version.patch ];

```suggestion
  postPatch = ''
    subtituteInPlace pyproject.toml --replace "3.0a3" "3.0.0a3"
    subtituteInPlace setup.py --replace "3.0a3" "3.0.0a3"
  '';
```
