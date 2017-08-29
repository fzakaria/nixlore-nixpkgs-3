From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add behave
Date: Tue, 29 Aug 2017 07:53:12 +0000
Message-ID: <28628.rc135717402@nixpkgs.nixlore.dev>
In-Reply-To: <28628.rc135710543@nixpkgs.nixlore.dev>
References: <28628@nixpkgs.nixlore.dev> <28628.rc135710543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28628#discussion_r135717402
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse/default.nix b/pkgs/development/python-modules/parse/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      name = "python-3.5-tests-compat.patch";
> +      url = "https://github.com/r1chardj0n3s/parse/pull/34.patch";
> +      sha256 = "16iicgkf3lwivmdnp3xkq4n87wjmr3nb77z8mwz67b7by9nnp3jg";
> +    })
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} test_parse.py

I hope not because then we would have issues also with `PYTHONPATH`.

In the end you need to be able to write `python test_parse.py` or `pypy test_parse.py` so I don't see any other way than using a variable like that here.
