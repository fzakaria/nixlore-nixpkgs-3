From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Sat, 31 Aug 2019 01:03:08 +0000
Message-ID: <67788.rc319705483@nixpkgs.nixlore.dev>
In-Reply-To: <67788.rc319685691@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev> <67788.rc319685691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#discussion_r319705483
X-GitHub-Login: risicle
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

Ok, tests WFM with simply:

```
  checkPhase = ''
    export HOME=$TMPDIR
    mv sfepy sfepy.hidden
    ${python.interpreter} run_tests.py
  '';
```

To get the tests to pass on my linux machine I need to also add

```  
  postPatch = ''
    rm tests/test_homogenization_perfusion.py
  '';
```

otherwise this test hangs indefinitely. However I don't know whether this is simply a symptom of my linux machine being slower than the mac, so it's probably worth disabling that test on all platforms.

Otherwise all passes for me on non-nixos linux and macos 10.13.
