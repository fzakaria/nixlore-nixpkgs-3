From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 22:48:51 +0000
Message-ID: <58154.rc268412080@nixpkgs.nixlore.dev>
In-Reply-To: <58154.rc268386444@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.rc268386444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268412080
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "0ii1jiwb8qa2y8cqa1zqn7mjax9l8bpf16k4clv616mxw1l0bvs6";
> +  };
> +
> +  buildInputs = [ pbr aiohttp ddt asynctest pytest_3 ];
> +
> +  # Skip a test which makes requests to httpbin.org
> +  checkPhase = ''
> +    ${python.interpreter} -m pytest -k "not test_address_as_instance_of_url_combined_with_pass_through"

Works after adding pytest to `checkInputs`.
