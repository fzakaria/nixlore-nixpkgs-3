From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.dyndnsc: init at 0.5.1
Date: Fri, 13 Sep 2019 21:46:59 +0000
Message-ID: <68663.rc324379145@nixpkgs.nixlore.dev>
In-Reply-To: <68663.rc324315480@nixpkgs.nixlore.dev>
References: <68663@nixpkgs.nixlore.dev> <68663.rc324315480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68663#discussion_r324379145
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dyndnsc/default.nix b/pkgs/development/python-modules/dyndnsc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace "bottle==" "bottle>="
> +
> +    # skip test that needs internet
> +    substituteInPlace dyndnsc/tests/detector/test_dnswanip.py \
> +      --replace "def test_dnswanip_detector_ipv4" "@pytest.mark.skip"$'\n'"    def test_dnswanip_detector_ipv4"
> +  '';
> +
> +  buildInputs = [ pytestrunner ];

Good catch.

Changed it.
