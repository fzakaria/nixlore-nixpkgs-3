From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weasyprint: init at 45
Date: Mon, 11 Mar 2019 12:37:03 +0000
Message-ID: <57377.rc264211128@nixpkgs.nixlore.dev>
In-Reply-To: <57377.patch.6c5f5f595bb4@nixpkgs.nixlore.dev>
References: <57377@nixpkgs.nixlore.dev> <57377.patch.6c5f5f595bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57377#discussion_r264211128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fontconfig,
> +  stdenv,
> +  pytestrunner,
> +  isPy3k
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "WeasyPrint";

```suggestion
  pname = "weasyprint";
```
You'll need to put `pname = "WeasyPrint";` inside `fetchPypi`.
