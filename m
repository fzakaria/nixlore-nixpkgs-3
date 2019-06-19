From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycategories: init at 1.2.0
Date: Wed, 19 Jun 2019 20:43:21 +0000
Message-ID: <63503.rc295515248@nixpkgs.nixlore.dev>
In-Reply-To: <63503.rc295504701@nixpkgs.nixlore.dev>
References: <63503@nixpkgs.nixlore.dev> <63503.rc295504701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63503#discussion_r295515248
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycategories/default.nix b/pkgs/development/python-modules/pycategories/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1vkza285jr2qzzq6bnyas93xx6my8rn3smc3vsdwa6kxx660l96w";
> +  };
> +
> +  nativeBuildInputs = [ pytestrunner ];
> +  buildInputs = [ (import ./infix.nix { inherit buildPythonPackage lib fetchPypi; }) ];
> +  checkInputs = [ pytest pytestcov ];
> +  # Python packages don't have a checkPhase, only an installCheckPhase

The problem you're having with the tests is because this author doesn't include the tests in the pypi package. In situations like this you can instead grab the source straight from the repo, in this case:

```
  src = fetchFromGitLab {
    owner = "danielhones";
    repo = pname;
    rev = "v${version}";
    sha256 = "1payrvy3diiv05dvwjf17vrf1ipl1ddx17fanksc5xd221l9qggl";
  };
```

remove the `doCheck = false;` and it all works for me.
