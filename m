From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: 0.3.0 -> 1.2.1
Date: Sat, 10 Feb 2018 23:46:58 +0000
Message-ID: <34826.rc167414640@nixpkgs.nixlore.dev>
In-Reply-To: <34826.rc167414325@nixpkgs.nixlore.dev>
References: <34826@nixpkgs.nixlore.dev> <34826.rc167414325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34826#discussion_r167414640
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pytest, coverage, libsodium, cffi, six, hypothesis}:
> +
> +buildPythonPackage rec {
> +  pname = "pynacl";
> +  version = "1.2.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromGitHub {

Mostly personal preference, honestly. I've seen many expressions in python-modules use fetchFromGitHub so I went with that.
Recent pynacl releases were about a day early on GitHub compared to PyPi.
