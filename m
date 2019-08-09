From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Fri, 09 Aug 2019 20:38:13 +0000
Message-ID: <66242.rc312640406@nixpkgs.nixlore.dev>
In-Reply-To: <66242.rc312631728@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev> <66242.rc312631728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#discussion_r312640406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -1,31 +1,33 @@
> [...]
> +, pre-commit
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pylibgen";
> -  version = "2.0.1";
> +  version = "2.0.2";
> +  disabled = !isPy3k;

hmm that's my bad, i stopped testing for 3.5, and 3.6 due to all the package builds :(
