From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3
Date: Sat, 04 May 2019 16:09:49 +0000
Message-ID: <59431.rc280986629@nixpkgs.nixlore.dev>
In-Reply-To: <59431.patch.84349b0da1e0@nixpkgs.nixlore.dev>
References: <59431@nixpkgs.nixlore.dev> <59431.patch.84349b0da1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59431#discussion_r280986629
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
> @@ -29,11 +29,11 @@ buildPythonPackage rec {
>  
>      # Should be a check input, but upstream lists it under "setup_requires".
>      # https://github.com/Kozea/pygal/issues/430
> -    pytestrunner
> +    (pytestrunner.overrideAttrs (oldAttrs: oldAttrs // { pytest = pytest_3; }))

pytestrunner.override
