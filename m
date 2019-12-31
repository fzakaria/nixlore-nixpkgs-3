From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scipy: 1.3.3 -> 1.4.1 enable tests use github src
Date: Tue, 31 Dec 2019 23:07:13 +0000
Message-ID: <76755.rc362290499@nixpkgs.nixlore.dev>
In-Reply-To: <76755.patch.4cbb0be40e01@nixpkgs.nixlore.dev>
References: <76755@nixpkgs.nixlore.dev> <76755.patch.4cbb0be40e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76755#discussion_r362290499
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -55,7 +54,7 @@ buildPythonPackage rec {
>    checkInputs = [
>      pytest
>      numpy
> -    scipy
> +    # scipy not included due to recursive dependency

Perhaps this could work:
```suggestion
    (scipy.override { pybind11 = null; })
```
