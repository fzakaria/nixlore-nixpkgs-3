From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 01:59:52 +0000
Message-ID: <63007.rc293180998@nixpkgs.nixlore.dev>
In-Reply-To: <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293180998
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
> +  };
> +
> +  doCheck = false; # tests written in Python 2; library compiles and runs properly otherwise.

I don't think this is true https://github.com/tarpas/pytest-testmon/commit/4c47a28d355842ec1f5e97c1f6d2253fae28909f.

I could run tests successfully with
```
checkPhase = ''
  pytest test
'';
```

(please also make `pytest` a `checkInputs`)
