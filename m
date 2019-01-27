From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Sun, 27 Jan 2019 14:44:21 +0000
Message-ID: <44086.rc251239945@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc251039605@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc251039605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251239945
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
> @@ -31,6 +31,8 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py --replace "pytest>=3.8.0,<3.9" "pytest"
> +    # Remove pycache dirs that cause the tests to fail with Python 3.6
> +    find tests -path '*/__pycache__*' -delete

Fixed
