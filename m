From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] init devpi-server at 4.3.1, bump devpi-client
Date: Tue, 05 Dec 2017 12:14:05 +0000
Message-ID: <32335.rc154926812@nixpkgs.nixlore.dev>
In-Reply-To: <32335.rc154922594@nixpkgs.nixlore.dev>
References: <32335@nixpkgs.nixlore.dev> <32335.rc154922594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32335#discussion_r154926812
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
> @@ -1,28 +1,49 @@
> -{ stdenv, pythonPackages, glibcLocales} :
> +{ stdenv
> +, lib
> +, python
> +, python3

you are right, this is a leftover from the times where i've tried to get the `test_test.py` tests running but failed in providing a python version with setuptools to the tox environment
