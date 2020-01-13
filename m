From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: installed git hook should have full path to binary
Date: Mon, 13 Jan 2020 20:07:20 +0000
Message-ID: <77638.rc366003202@nixpkgs.nixlore.dev>
In-Reply-To: <77638.patch.7c9b9ab9eba9@nixpkgs.nixlore.dev>
References: <77638@nixpkgs.nixlore.dev> <77638.patch.7c9b9ab9eba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77638#discussion_r366003202
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit/default.nix b/pkgs/development/python-modules/pre-commit/default.nix
> @@ -38,6 +43,11 @@ buildPythonApplication rec {
>    # slow and impure
>    doCheck = false;
>  
> +  preFixup = ''
> +    substituteInPlace $out/lib/${python.libPrefix}/site-packages/pre_commit/resources/hook-tmpl \

```suggestion
    substituteInPlace $out/lib/${python.sitePackages}/pre_commit/resources/hook-tmpl \
```
