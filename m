From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.responses: 0.10.6 -> 0.10.7
Date: Sun, 01 Dec 2019 21:18:51 +0000
Message-ID: <74799.rc352373563@nixpkgs.nixlore.dev>
In-Reply-To: <74799.patch.efe7ed31b574@nixpkgs.nixlore.dev>
References: <74799@nixpkgs.nixlore.dev> <74799.patch.efe7ed31b574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74799#discussion_r352373563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
> @@ -1,16 +1,27 @@
> -{ buildPythonPackage, fetchPypi
> -, cookies, mock, requests, six }:
> +{ buildPythonPackage, fetchPypi, lib, python3Packages }:

while in python-modules, please import the packages individually:
```suggestion
{ buildPythonPackage, fetchPypi, lib, cookies, mock, requests, six, flake8, pytest, pytestcov, pytest-localserver }:
```
