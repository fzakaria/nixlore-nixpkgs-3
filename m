From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Thu, 05 Dec 2019 07:17:17 +0000
Message-ID: <74998.rc354140767@nixpkgs.nixlore.dev>
In-Reply-To: <74998.r327342880@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev> <74998.r327342880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r354140767
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gertty/default.nix b/pkgs/development/tools/gertty/default.nix
> @@ -0,0 +1,48 @@
> +{ python3, python3Packages, stdenv }:
> +
> +python3.pkgs.buildPythonPackage rec {

If you only want to expose the `gertty` command-line script, please use `buildPythonApplication`, if you also want to expose gertty as python-library, please move the package to `python-modules`. This has the advantage of people being able to choose which interpreter they want the library for: `python36Packages.gertty`, `python37Packages.gertty`. (See 15.17.2.2.2 in the manual: https://nixos.org/nixpkgs/manual/) (In later case you would then add: `gertty = with python3Packages; toPythonApplication gertty` to `all-packages.nix`
