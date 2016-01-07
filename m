From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.5-pip is missing bin/pip
Date: Thu, 07 Jan 2016 08:05:39 +0000
Message-ID: <12190.c169590827@nixpkgs.nixlore.dev>
In-Reply-To: <12190@nixpkgs.nixlore.dev>
References: <12190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12190#issuecomment-169590827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Why do you need pip? The recommended way to work with Python packages on Nix is by writing expressions to build Python packages.
2. The `pip` package doesn't actually include any script (see `setup.py`, `scripts` is missing from `setup()` ).

In `bootstrapped-pip` we manually create the script:

``` nix
  installPhase = ''

    # install pip binary
    echo '${python.interpreter} -m pip "$@"' > $out/bin/pip
    chmod +x $out/bin/pip
```

We could do this in the normal `pip` package as well actually.
