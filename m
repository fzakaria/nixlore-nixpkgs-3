From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.monkeyhex: init at 1.7.1
Date: Wed, 13 Nov 2019 22:18:45 +0000
Message-ID: <64998.rc346033204@nixpkgs.nixlore.dev>
In-Reply-To: <64998.patch.dc73e2dd2498@nixpkgs.nixlore.dev>
References: <64998@nixpkgs.nixlore.dev> <64998.patch.dc73e2dd2498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64998#discussion_r346033204
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monkeyhex/default.nix b/pkgs/development/python-modules/monkeyhex/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5ba913df664c34f3ce53916c83872fddf750adc78a0b0ecdd316ac3e728bb019";
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +

I would be honest about the amount of testing the package has, and then add pythonImportsCheck to make sure that it doesn't immediate error when someone tries to use it.


```suggestion

  # no tests in repo
  doCheck = false;
  
  # verify imports still work
  pythonImportsCheck = [ "monkeyhex" ];
```
