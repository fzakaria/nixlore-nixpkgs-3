From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add matrix-python-sdk (pypi: matrix-client)
Date: Thu, 24 Aug 2017 17:20:21 +0000
Message-ID: <28538.rc135077069@nixpkgs.nixlore.dev>
In-Reply-To: <28538.rc135059601@nixpkgs.nixlore.dev>
References: <28538@nixpkgs.nixlore.dev> <28538.rc135059601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28538#discussion_r135077069
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-client/default.nix b/pkgs/development/python-modules/matrix-client/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "15kx5px26hwr0sxpyjk4w61fjnabg1b57hwys1nyarc0jx4qjhiq";
> +  };
> +
> +  buildInputs = with pythonPackages; [ requests ];
> +
> +  # Tests need extra requirements, disabling for now.
> +  doCheck = false;

Tried to get the tests up and running:

For python2 it worked (but `setup.py test` doesn't seem to do anything. `pytest` does however, so I added a `checkPhase` (possible the setup check is something else?))

Then I tried python3 (which should be supported) but that fails on a simple build (also without doCheck) so consider this PR on halt until I figure out the python3 thing. (I'll \@mention you when I'm done)

Snippet from the failed build in case you have any immediate hunches:

    Processing ./matrix_client-0.0.6-py3-none-any.whl
    Collecting requests (from matrix-client==0.0.6)
      Could not find a version that satisfies the requirement requests (from matrix-client==0.0.6) (from versions: )
    No matching distribution found for requests (from matrix-client==0.0.6)
