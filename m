From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isort: 4.2.5 -> 4.3.4
Date: Sat, 28 Apr 2018 13:40:42 +0000
Message-ID: <36426.rc184854016@nixpkgs.nixlore.dev>
In-Reply-To: <36426.rc184741801@nixpkgs.nixlore.dev>
References: <36426@nixpkgs.nixlore.dev> <36426.rc184741801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36426#discussion_r184854016
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "isort";
> +  version = "4.3.4";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1y0yfv56cqyh9wyg7kxxv9y5wmfgcq18n7a49mp7xmzka2bhxi5r";
> +  };
> +  propagatedBuildInputs = [ ] ++ optionals isPy27 [ futures ];
> +  # Some tests not pass

No, there is 3 tests which fails when i make `nox-review ...` I have no idea why...
