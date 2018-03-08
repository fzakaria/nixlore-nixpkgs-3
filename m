From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Thu, 08 Mar 2018 22:51:30 +0000
Message-ID: <36359.rc173317991@nixpkgs.nixlore.dev>
In-Reply-To: <36359.patch.df9148c2aa2f@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev> <36359.patch.df9148c2aa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#discussion_r173317991
X-GitHub-Login: Mic92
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

So this is not supposed to be executed with the python version one wants to run the tests with? https://github.com/behave/behave
