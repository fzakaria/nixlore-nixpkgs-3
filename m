From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor_agent: fix startup error
Date: Fri, 18 Oct 2019 18:45:13 +0000
Message-ID: <71290.rc336628629@nixpkgs.nixlore.dev>
In-Reply-To: <71290.rc336562737@nixpkgs.nixlore.dev>
References: <71290@nixpkgs.nixlore.dev> <71290.rc336562737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71290#discussion_r336628629
X-GitHub-Login: alinnow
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

Alright, sure. I'll revert that part.
