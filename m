From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 16:43:26 +0000
Message-ID: <56303.rc259629411@nixpkgs.nixlore.dev>
In-Reply-To: <56303.rc259628249@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.rc259628249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259629411
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/partd/default.nix b/pkgs/development/python-modules/partd/default.nix
> @@ -24,6 +24,7 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      rm partd/tests/test_zmq.py # requires network & fails
> +    rm partd/tests/test_pandas.py # broken tests with pandas 0.24.x builds in 0.3.9 release

Fixed.
