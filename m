From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 8.2.3 -> 9.0.3
Date: Fri, 13 Sep 2019 20:20:23 +0000
Message-ID: <68697.rc324353617@nixpkgs.nixlore.dev>
In-Reply-To: <68697.patch.82c4218fe95c@nixpkgs.nixlore.dev>
References: <68697@nixpkgs.nixlore.dev> <68697.patch.82c4218fe95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68697#discussion_r324353617
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -45,6 +45,10 @@ in buildPythonApplication rec {
>      setuptools_scm
>    ];
>  
> +  propagatedNativeBuildInputs = with python3Packages; [
> +    setuptools

I believe this can be removed, I tested it locally, and was able to get it to build and print a usage statement
```suggestion
```
