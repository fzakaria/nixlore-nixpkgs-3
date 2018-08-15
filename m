From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 23:36:38 +0000
Message-ID: <45061.rc210441404@nixpkgs.nixlore.dev>
In-Reply-To: <45061.patch.1022c3c25a16@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev> <45061.patch.1022c3c25a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#discussion_r210441404
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
> @@ -22,13 +22,30 @@ buildPythonPackage rec {
> [...]
>        sha256 = "0yh66gial6bx7kbl7s7lkzljnkpgvgr8yahqqcq9z76d0w752dir";
>      })
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    # `rev` is part of utillinux on NixOS which is not available on `nixpks` for darwin:
> +    # https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=271763ba-2ae7-4098-b469-b82b1d8edb9b
> +    (fetchpatch {
> +      url = "https://github.com/alpernebbi/git-annex-adapter/commit/0b60b4577528b309f6ac9d47b55a00dbda9850ea.patch";
> +      sha256 = "0yh66gial6bx7kbl7s7lkzljnkpgvgr8yahqqcq9z76d0w752did";

Looks like this hash is wrong.
