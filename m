From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-admin: pin to flit-core 3.x (and other fixes)
Date: Sun, 27 Dec 2026 10:02:45 +0000
Message-ID: <607917.rc5065666698@nixpkgs.nixlore.dev>
In-Reply-To: <607917.patch.055dfbd0d8e0@nixpkgs.nixlore.dev>
References: <607917@nixpkgs.nixlore.dev> <607917.patch.055dfbd0d8e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607917#discussion_r5065666698
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227100245.5WUVN97NJeZFWw7xZNFgLnR3h621TV4NoN25in1qVog@z>

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -119,6 +119,8 @@ buildPythonPackage rec {
>      ];
>    };
>  
> +  # FIXME: Checks are broken
> +  doCheck = false;

Lets just disable `test_different_bind_joins` instead, at leat
```suggestion
  disabledTests = [
    # upstream fixture is incompatible with SQLAlchemy 2.1 (sqlite URI warnings)
    "test_different_bind_joins"
  ];
```
