From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Mon, 30 Sep 2019 13:09:11 +0000
Message-ID: <70055.rc329566373@nixpkgs.nixlore.dev>
In-Reply-To: <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r329566373
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "qds_sdk";
> +    sha256 = "113qrfz165sqcbndgdpvr4q7p08bdfw53sh1wrkvip8g2cngh6p3";
> +  };
> +
> +  # No tests available
> +  doCheck = true;

since they don't distribute tests with their sdist pypi package, we could also pull from github: https://github.com/qubole/qds-sdk-py.

Tests are pretty import to ensure the the package isn't going to be broken when upstream dependencies get bumped :)
