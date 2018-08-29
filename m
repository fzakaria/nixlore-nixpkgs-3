From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx-jinja: 0.2.1 -> 1.1.0, Python 3 support
Date: Wed, 29 Aug 2018 19:10:29 +0000
Message-ID: <45763.rc213800315@nixpkgs.nixlore.dev>
In-Reply-To: <45763.patch.c48d46adeef5@nixpkgs.nixlore.dev>
References: <45763@nixpkgs.nixlore.dev> <45763.patch.c48d46adeef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45763#discussion_r213800315
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13173,19 +13173,20 @@ in {
>    sphinx-jinja = buildPythonPackage (rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
