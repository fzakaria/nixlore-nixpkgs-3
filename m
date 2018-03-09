From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Fri, 09 Mar 2018 01:41:38 +0000
Message-ID: <36359.rc173345435@nixpkgs.nixlore.dev>
In-Reply-To: <36359.rc173317991@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev> <36359.rc173317991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#discussion_r173345435
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  buildPythonApplication rec {
>    pname = "behave";
> -  version = "1.2.5";
> +  version = "1.2.6";
>    name = "${pname}-${version}";
>  
> -  disabled = pythonAtLeast "3.6";
> +  disabled = isPy27;

You are correct and I'll add python27 back in.  Thanks for pointing out a bad solution.

On a slightly tangential note, how much longer will python27 be the default python installation and available on NixOS?
