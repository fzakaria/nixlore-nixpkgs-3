From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 13:03:26 +0000
Message-ID: <34761.rc167221614@nixpkgs.nixlore.dev>
In-Reply-To: <34761.r95412264@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.r95412264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167221614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/papis/default.nix b/pkgs/applications/office/papis/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, configparser, habanero, papis-python-rofi, pylibgen
> +, prompt_toolkit, pyparser, python_magic, pyyaml
> +, requests, unidecode, urwid, vobject, tkinter
> +, pkgs
> +}:
> +
> +buildPythonPackage rec {
> +  name = "papis-${version}";

Please specify `pname` and leave out `name`.
Same for the other packages.
