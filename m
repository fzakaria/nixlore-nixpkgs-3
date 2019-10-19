From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Sat, 19 Oct 2019 02:38:28 +0000
Message-ID: <70995.rc336718933@nixpkgs.nixlore.dev>
In-Reply-To: <70995.patch.b46d4eae600e@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.patch.b46d4eae600e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r336718933
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/deeptools/default.nix b/pkgs/applications/science/biology/deeptools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, pybigwig
> +, pysam
> +, matplotlib
> +, plotly
> +, deeptoolsintervals
> +}:
> +
> +buildPythonPackage rec {

if you move this out of python-modules
```suggestion
buildPythonApplication rec {
```
