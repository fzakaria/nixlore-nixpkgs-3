From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pywinrm: 0.1.1 -> 0.2.2
Date: Sun, 28 May 2017 18:47:51 +0000
Message-ID: <26161.c304532749@nixpkgs.nixlore.dev>
In-Reply-To: <26161@nixpkgs.nixlore.dev>
References: <26161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26161#issuecomment-304532749
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback! I force pushed the branch after added the following changes:

* moved the three libraries into dedicated files under `pkgs/development/python-modules/`
* switched to using the proper `checkInputs`
* instead of `fetchurl`, refactored to use `fetchpypi` when possible and `fetchFromGitHub` for *ntlm-auth* since they strip out the tests directory in the PyPI tarball
