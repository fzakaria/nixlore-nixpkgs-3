From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:16:05 +0000
Message-ID: <54425.rc249487087@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194645680@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194645680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249487087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  checkInputs = [
> +    pytestcov
> +    pytestrunner
> +    pytest-flake8
> +    pytest-isort
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
Please also do so for the other packages.
