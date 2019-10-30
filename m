From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Wed, 30 Oct 2019 22:18:46 +0000
Message-ID: <70995.rc340885225@nixpkgs.nixlore.dev>
In-Reply-To: <70995.rc336718969@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.rc336718969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r340885225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/deeptools/default.nix b/pkgs/applications/science/biology/deeptools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, pysam
> +, matplotlib
> +, plotly
> +, deeptoolsintervals
> +}:
> +
> +buildPythonPackage rec {
> +

The reasoning behind moving it from python-packages, is that it's meant to be used a standalone application and not imported by other python packages. It's to avoid the situation in which someone will try to do `propagatedBuildInputs = [ deeptools ];` in another python packages, which is probably not what you want. 

Another reason for doing this, is that some applications have very specific package versions which may deviate greatly from what's available in python-modules, https://github.com/NixOS/nixpkgs/pull/71797 for example
