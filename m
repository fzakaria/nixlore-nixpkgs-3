From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 12:24:40 +0000
Message-ID: <49409.rc237061718@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236854281@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236854281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r237061718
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

:+1: 
Sometimes packages break because of issues in the test suite (unstable tests, improperly configured testing frameworks). I just wanted to know if you have an idea what might happen there, but IMHO we shouldn't invest time to support older Python3.x versions.
