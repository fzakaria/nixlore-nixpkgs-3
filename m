From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xmlrunner: init at 1.7.7
Date: Wed, 29 Jan 2020 12:46:35 +0000
Message-ID: <78695.rc372361638@nixpkgs.nixlore.dev>
In-Reply-To: <78695.rc371918761@nixpkgs.nixlore.dev>
References: <78695@nixpkgs.nixlore.dev> <78695.rc371918761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78695#discussion_r372361638
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlrunner/default.nix b/pkgs/development/python-modules/xmlrunner/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "xmlrunner";
> +  version = "1.7.7";

This is a dependency of a python-irodsclient:
https://github.com/irods/python-irodsclient/blob/v0.8.2/setup.py

Which I would like to add in an upcoming PR from:
https://github.com/NixOS/nixpkgs/compare/master...WorldQuant:wq_python-irodsclient?expand=1#diff-b1d0e98bcf35fca90fb661d9052e4135
