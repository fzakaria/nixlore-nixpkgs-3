From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygam: init at 0.8.0
Date: Fri, 06 Sep 2019 22:24:22 +0000
Message-ID: <68222.rc321929658@nixpkgs.nixlore.dev>
In-Reply-To: <68222.patch.ad5f497bf552@nixpkgs.nixlore.dev>
References: <68222@nixpkgs.nixlore.dev> <68222.patch.ad5f497bf552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68222#discussion_r321929658
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygam/default.nix b/pkgs/development/python-modules/pygam/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rli8w0fgfr6mxk5cx3n6i5zafi1j0abl2nslrrdxzmjm2p03bjw";
> +  };
> +
> +  propagatedBuildInputs = [ future numpy pandas progressbar2 scipy ];
> +  checkInputs = [ pytest ];

Note that the check phase doesn't actually succeed in finding/running any tests. To get these working you have to add a custom `checkPhase` too:

```
  checkPhase = ''
    cd pygam/tests
    pytest
  '';
```

This passes successfully for me on non-nixos linux x86_64 & macos 10.13.
