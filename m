From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graspy: init at 0.2
Date: Wed, 01 Apr 2020 05:42:38 +0000
Message-ID: <83910.rc401367661@nixpkgs.nixlore.dev>
In-Reply-To: <83910.patch.430b3e2502d3@nixpkgs.nixlore.dev>
References: <83910@nixpkgs.nixlore.dev> <83910.patch.430b3e2502d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83910#discussion_r401367661
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graspy/default.nix b/pkgs/development/python-modules/graspy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  propagatedBuildInputs = [
> +    matplotlib
> +    networkx
> +    numpy
> +    scikitlearn
> +    scipy
> +    seaborn
> +  ];

generally inputs are listed first before checkinputs/phase
```suggestion

  propagatedBuildInputs = [
    matplotlib
    networkx
    numpy
    scikitlearn
    scipy
    seaborn
  ];
  
  checkInputs = [ pytest pytestcov ];

  checkPhase = ''
    runHook preCheck
    # `test_autogmm` takes too long; fixed in next release (graspy/pull/328)
    pytest tests -k 'not test_autogmm'
    runHook postCheck
  '';

```
