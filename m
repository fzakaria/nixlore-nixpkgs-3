From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Sun, 01 Sep 2019 19:11:50 +0000
Message-ID: <67788.rc319771651@nixpkgs.nixlore.dev>
In-Reply-To: <67788.rc319685691@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev> <67788.rc319685691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#discussion_r319771651
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    tables
> +    sympy
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} setup.py build_ext --inplace
> +    ${python.interpreter} -c "import sfepy"
> +    ${python.interpreter} tests/test_assembling.py

Agree, all good points. Thanks for the feedback.
