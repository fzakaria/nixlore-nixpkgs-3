From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Tue, 10 Sep 2019 15:15:23 +0000
Message-ID: <52580.rc322804679@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r322804679
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = version;
> +    sha256 = "1rij9ws9nhsmagiy1vclzliiqfkxi006rf65qvrw1k3sm2s8p5g0";
> +  };
> +
> +  checkInputs = [ pytestCheckHook pytestcov ];
> +  propagatedBuildInputs = [ flake8 click pyyaml six ];
> +
> +  disabledTests = if isPy36 then [

```suggestion
  disabledTests = lib.optionals isPy36 [
    "test_cli"
    "test_choice_default"
  ];
```
