From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.faker: 1.0.1 -> 1.0.2
Date: Wed, 23 Jan 2019 14:41:31 +0000
Message-ID: <54501.rc250221877@nixpkgs.nixlore.dev>
In-Reply-To: <54501.patch.4ecd09ecb803@nixpkgs.nixlore.dev>
References: <54501@nixpkgs.nixlore.dev> <54501.patch.4ecd09ecb803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54501#discussion_r250221877
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
> @@ -33,6 +33,10 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace "pytest>=3.8.0,<3.9" "pytest"
>    '';
> 
> +  preCheck = ''
> +    find tests -type d -name "__pycache__" | xargs rm -r

Doing `-exec rm -r "{}" \;` fails on me so the next best thing.
