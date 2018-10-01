From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: Improve django version support
Date: Mon, 01 Oct 2018 07:31:55 +0000
Message-ID: <47484.c425814139@nixpkgs.nixlore.dev>
In-Reply-To: <47484@nixpkgs.nixlore.dev>
References: <47484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47484#issuecomment-425814139
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay…

I do not think this is a good idea to have that in `python-packages.nix`. If any-one tries to use django-raster with any other django app, then with this kind of approach it will end up with 2 different versions of django in its dependencies, and things will probably go wrong.

The preferred approach, I think, would be to override `pythonPackages` to make use `django_2_1` as `django:

```nix
let python3 = pkgs.python3.override {
      packageOverrides = sef: super: {
        django = super.django_2_1;
      };
    };
in python3.pkgs.buildPythonPackage {
  …
}
```

With such approach, only one version of django it used, but yes, the price is that `django-raster` cannot build without an altered `python` packages set.
