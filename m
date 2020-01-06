From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.annoy: add missing h5py dependency
Date: Mon, 06 Jan 2020 09:54:28 +0000
Message-ID: <77036.rc363224933@nixpkgs.nixlore.dev>
In-Reply-To: <77036.patch.340513be1b3e@nixpkgs.nixlore.dev>
References: <77036@nixpkgs.nixlore.dev> <77036.patch.340513be1b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77036#discussion_r363224933
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annoy/default.nix b/pkgs/development/python-modules/annoy/default.nix
> @@ -13,6 +14,8 @@ buildPythonPackage rec {
>      sha256 = "fe2779664bd8846f2d67191a7e6010b8df890ac4586336748fd0697f31654379";
>    };
>  
> +  nativeBuildInputs = [ h5py ];

this is typically a run-time dependency
