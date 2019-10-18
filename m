From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor_agent: fix startup error
Date: Fri, 18 Oct 2019 15:59:25 +0000
Message-ID: <71290.rc336562737@nixpkgs.nixlore.dev>
In-Reply-To: <71290.patch.be6a20aa8bb7@nixpkgs.nixlore.dev>
References: <71290@nixpkgs.nixlore.dev> <71290.patch.be6a20aa8bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71290#discussion_r336562737
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor_agent/default.nix b/pkgs/development/python-modules/trezor_agent/default.nix
> @@ -8,11 +8,12 @@
> [...]
>  , semver
> +, setuptools
>  , wheel
>  , pinentry
>  }:
>  
> -buildPythonPackage rec{
> +buildPythonApplication rec{

I would keep this as buildPythonPackages while it's in the python-modules directory. If you wanted to do a top-level export, then you can just do `toPythonApplication python3Packages.trezor_agent`
