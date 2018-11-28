From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 07:31:29 +0000
Message-ID: <49409.rc236966374@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236854281@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236854281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236966374
X-GitHub-Login: jluttine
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

I don't know. :slightly_smiling_face: I'm not familiar with the package but I would assume the package doesn't work as expected if the tests fail, thus I'd disable the package. I've made a bug report upstream (the link in the comment): https://github.com/0compute/yanc/issues/10
