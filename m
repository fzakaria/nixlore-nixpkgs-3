From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-filter: init at 2.1.0
Date: Wed, 19 Jun 2019 21:06:24 +0000
Message-ID: <63504.rc295524058@nixpkgs.nixlore.dev>
In-Reply-To: <63504.rc295503889@nixpkgs.nixlore.dev>
References: <63504@nixpkgs.nixlore.dev> <63504.rc295503889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63504#discussion_r295524058
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3dafb7d2810790498895c22a1f31b2375795910680ac9c1432821cbedb1e176d";
> +  };
> +
> +  doCheck = false;

Ok provided you have `django-crispy-forms` available, it's quite simple to enable the tests:

```
  checkInputs = [
    djangorestframework
    mock
    django-crispy-forms
  ];
  checkPhase = ''
    ${python.interpreter} runtests.py
  '';
```

However a single test fails. This corresponds to an upstream issue https://github.com/carltongibson/django-filter/issues/1050 which has luckily been fixed, and we can pull in that fix's changeset as a patch:

```
  patches = [
    (fetchpatch {
      name = "fix-dst-test.patch";
      url = https://github.com/carltongibson/django-filter/pull/1058/commits/9c0b06610dbd5b69a006ae121d383ef49cc70fff.patch;
      sha256 = "0rrbqxjcwwkcldxi1q38cf2wcl9rgk7yyyc6rxwswi45r9sxihgb";
    })
  ];
```

With the above two modifications, the tests pass for me non-nixos linux x86_64 & macos 10.13
