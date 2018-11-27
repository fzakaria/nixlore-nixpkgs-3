From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Tue, 27 Nov 2018 21:30:57 +0000
Message-ID: <49409.rc236854281@nixpkgs.nixlore.dev>
In-Reply-To: <49409.patch.5d2ac2cd0674@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.patch.5d2ac2cd0674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236854281
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yanc/default.nix b/pkgs/development/python-modules/yanc/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, nose }:
> +
> +buildPythonPackage rec {
> +  pname = "yanc";
> +  version = "0.3.3";
> +
> +  # Tests fail on Python>=3.5. See: https://github.com/0compute/yanc/issues/10
> +  disabled = !(pythonOlder "3.5");

does "tests fail" mean that the package is broken? Otherwise you could simply write `doCheck = pythonOlder "2.5"`.
