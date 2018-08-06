From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Mon, 06 Aug 2018 20:16:21 +0000
Message-ID: <44571.rc208015677@nixpkgs.nixlore.dev>
In-Reply-To: <44571.patch.16cfc2a602ca@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev> <44571.patch.16cfc2a602ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#discussion_r208015677
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1102,6 +1102,20 @@ in {
>  
>    cheroot = callPackage ../development/python-modules/cheroot {};
>  
> +  cli-helpers = buildPythonPackage rec {

This needs to be put in `pkgs/development/python-modules/cli-helpers/default.nix`. The expression should adhere to the newest standards (`pname` etc.) and adding `cli-helpers` should be a separate commit.
