From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Sat, 20 Jan 2018 11:12:01 +0000
Message-ID: <31180.rc162780188@nixpkgs.nixlore.dev>
In-Reply-To: <31180.r90301087@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev> <31180.r90301087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r162780188
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/python-language-server/default.nix b/pkgs/servers/python-language-server/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, fetchPypi
> +, buildPythonApplication
> +, pythonOlder
> +, configparser ? null
> +}:
> +
> +let
> +  need_cfgparser=pythonOlder "3.0";

This can just be put inline, instead of having a variable for it.
