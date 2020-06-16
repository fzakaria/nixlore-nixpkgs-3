From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Tue, 16 Jun 2020 22:46:26 +0000
Message-ID: <88698.rc441183760@nixpkgs.nixlore.dev>
In-Reply-To: <88698.patch.008a3358f8e2@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev> <88698.patch.008a3358f8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#discussion_r441183760
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv
> +, fetchFromGitHub
> +, python
> +, sdnotify
> +, systemd
> +}:
> +
> +python.pkgs.buildPythonApplication rec {

sorry, i looked over this earlier, packages in `python-modules` need to use buildPythonPackage, and generally python packages are imported individually
```suggestion
buildPythonPackage rec {
```
