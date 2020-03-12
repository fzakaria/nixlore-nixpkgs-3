From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytest-html: init at 2.1.0
Date: Thu, 12 Mar 2020 00:55:06 +0000
Message-ID: <82363.rc391349667@nixpkgs.nixlore.dev>
In-Reply-To: <82363.patch.be8e67c50363@nixpkgs.nixlore.dev>
References: <82363@nixpkgs.nixlore.dev> <82363.patch.be8e67c50363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82363#discussion_r391349667
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-html/default.nix b/pkgs/development/python-modules/pytest-html/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder
> +, pytest, pytest-metadata, setuptools_scm }:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-html";
> +  version = "2.1.0";

```suggestion
  version = "2.1.0";
  disabled = pythonOlder "3.6";
```
