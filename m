From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Thu, 14 Nov 2019 20:16:40 +0000
Message-ID: <73074.rc346525166@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc346002498@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc346002498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346525166
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakebite/default.nix b/pkgs/development/python-modules/snakebite/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    protobuf
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "'argparse'" ""

argparse is part of Python 2.7:

https://docs.python.org/2/library/argparse.html
