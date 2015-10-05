From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell-widgets doesn't build
Date: Mon, 05 Oct 2015 23:51:31 +0000
Message-ID: <10245.c145700529@nixpkgs.nixlore.dev>
In-Reply-To: <10245@nixpkgs.nixlore.dev>
References: <10245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10245#issuecomment-145700529
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding 

```
  ipywidgets = pkgs.pythonPackages.buildPythonPackage rec {
    version = "4.0.2";
    name = "ipywidgets-${version}";

    src = pkgs.fetchurl {
      url = "https://pypi.python.org/packages/source/i/ipywidgets/${name}.tar.gz";
      sha256 = "1afwddaslf62ba75679s059z36zfamcx454q2lgd97xqsp30hqmf";
    };

    propagatedBuildInputs = with pkgs.pythonPackages; [ipython_genutils notebook decorator pyzmq ipython jupyter_client ipykernel];

    meta = {
      description = "IPython HTML widgets for Jupyter";
      homepage = http://ipython.org/;
      license = pkgs.lib.licenses.bsd3;
    };

  };
```

to my ~/.nixpkgs/config.nix makes the widgets functional.
