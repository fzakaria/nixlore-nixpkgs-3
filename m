From: "tetraptych" <tetraptych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygam: init at 0.8.0
Date: Fri, 06 Sep 2019 23:28:55 +0000
Message-ID: <68222.rc321940084@nixpkgs.nixlore.dev>
In-Reply-To: <68222.rc321917993@nixpkgs.nixlore.dev>
References: <68222@nixpkgs.nixlore.dev> <68222.rc321917993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68222#discussion_r321940084
X-GitHub-Login: tetraptych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygam/default.nix b/pkgs/development/python-modules/pygam/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.8.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rli8w0fgfr6mxk5cx3n6i5zafi1j0abl2nslrrdxzmjm2p03bjw";
> +  };
> +
> +  propagatedBuildInputs = [ future numpy pandas progressbar2 scipy ];

Unfortunately it seems that the original library lists `future` as a requirement for all Python versions: https://github.com/dswah/pyGAM/blob/master/flit.ini#L16 .

After implementing the `isPy27` change, I receive the following error when running `nix-build . -A python3Packages.pygam`: 

```
Collecting future (from pygam==0.8.0)
  ERROR: Could not find a version that satisfies the requirement future (from pygam==0.8.0) (from versions: none)
ERROR: No matching distribution found for future (from pygam==0.8.0)
builder for '/nix/store/z6pcixliz8xlrbhwd76i074r0s36m59m-python3.7-pygam-0.8.0.drv' failed with exit code 1
error: build of '/nix/store/z6pcixliz8xlrbhwd76i074r0s36m59m-python3.7-pygam-0.8.0.drv' failed
```

Please advise.
