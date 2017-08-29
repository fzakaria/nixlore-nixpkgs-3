From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add behave
Date: Tue, 29 Aug 2017 07:17:18 +0000
Message-ID: <28628.rc135710543@nixpkgs.nixlore.dev>
In-Reply-To: <28628.patch.04de78e61687@nixpkgs.nixlore.dev>
References: <28628@nixpkgs.nixlore.dev> <28628.patch.04de78e61687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28628#discussion_r135710543
X-GitHub-Login: Mic92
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

@FRidh is there actually a reason `${python.interpreter}` is used all over the place in `python-modules` instead of just `python` which should be in `PATH`?
